import 'dart:convert';

String? sanitizeDownloadErrorMessage(String? message) {
  final text = message?.trim();
  if (text == null || text.isEmpty) return null;
  if (looksLikeHtmlPayload(text)) return null;
  if (looksLikeJsonErrorPayload(text)) return null;
  return text;
}

bool looksLikeHtmlPayload(String? value) {
  final text = value?.trimLeft().toLowerCase();
  if (text == null || text.isEmpty) return false;

  final doctypeIndex = text.indexOf('doctype html');
  final htmlIndex = text.indexOf('<html');
  return text.startsWith('<!doctype html') ||
      text.startsWith('<doctype html') ||
      text.startsWith('<html') ||
      (doctypeIndex >= 0 && doctypeIndex < 120) ||
      (htmlIndex >= 0 && htmlIndex < 120);
}

bool looksLikeJsonErrorPayload(String? value) {
  final text = value?.trimLeft();
  if (text == null || text.isEmpty) return false;
  if (!text.startsWith('{') && !text.startsWith('[')) return false;

  try {
    final decoded = jsonDecode(text);
    return _decodedJsonLooksLikeError(decoded);
  } on FormatException {
    final limit = text.length > 1024 ? 1024 : text.length;
    final lower = text.substring(0, limit).toLowerCase();
    return lower.contains('"success"') && lower.contains('false') ||
        lower.contains('video_source_not_found') ||
        lower.contains('"error"') ||
        lower.contains('"errors"');
  }
}

bool _decodedJsonLooksLikeError(Object? value) {
  if (value is Map) {
    final success = value['success'];
    if (success == false) return true;
    if (value.containsKey('error') || value.containsKey('errors')) return true;

    final code = value['code']?.toString().toLowerCase();
    final message = value['message']?.toString().toLowerCase();
    if (_textLooksLikeError(code) || _textLooksLikeError(message)) {
      return true;
    }

    return value.values.any(_decodedJsonLooksLikeError);
  }

  if (value is List) {
    return value.any(_decodedJsonLooksLikeError);
  }

  return false;
}

bool _textLooksLikeError(String? text) {
  if (text == null) return false;
  return text.contains('error') ||
      text.contains('fail') ||
      text.contains('not_found') ||
      text.contains('not found') ||
      text.contains('unavailable') ||
      text.contains('unauthorized') ||
      text.contains('forbidden') ||
      text.contains('expired');
}
