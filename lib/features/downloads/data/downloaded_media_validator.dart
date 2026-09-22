import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'download_error_sanitizer.dart';
import 'models/downloaded_media_record.dart';

const invalidDownloadedFileErrorKey = 'downloads.file_invalid';

Future<bool> downloadedMediaFileLooksInvalid(
  DownloadedMediaRecord record,
  String path, {
  String? responseMimeType,
  String? responseBody,
}) async {
  if (downloadResponseLooksInvalid(
    record.type,
    mimeType: responseMimeType,
    responseBody: responseBody,
  )) {
    return true;
  }

  try {
    final file = File(path);
    if (!await file.exists()) return true;

    final length = await file.length();
    if (length == 0) return true;

    final bytes = await _readPrefix(file, length);
    if (downloadedBytesLookLikeErrorPayload(bytes)) return true;

    if (record.type == DownloadedMediaType.video) {
      return downloadedVideoPrefixLooksInvalid(bytes, fileLength: length);
    }

    return false;
  } on Object {
    return true;
  }
}

Future<bool> downloadedMediaFileHasInvalidPayload(
  DownloadedMediaRecord record,
  String path, {
  String? responseBody,
}) async {
  if (downloadResponseLooksInvalid(record.type, responseBody: responseBody)) {
    return true;
  }

  try {
    final file = File(path);
    if (!await file.exists()) return false;

    final length = await file.length();
    if (length == 0) return false;

    final bytes = await _readPrefix(file, length);
    if (downloadedBytesLookLikeErrorPayload(bytes)) return true;

    if (record.type != DownloadedMediaType.video) return false;
    return downloadedVideoPrefixHasInvalidPayload(bytes);
  } on Object {
    return false;
  }
}

bool downloadResponseLooksInvalid(
  DownloadedMediaType type, {
  String? mimeType,
  String? responseBody,
}) {
  if (looksLikeHtmlPayload(responseBody)) return true;
  if (looksLikeJsonErrorPayload(responseBody)) return true;

  return false;
}

bool downloadedVideoPrefixLooksInvalid(
  List<int> bytes, {
  required int fileLength,
}) {
  if (fileLength == 0) return true;
  if (downloadedVideoPrefixHasInvalidPayload(bytes)) return true;

  if (_containsAscii(bytes, 'ftyp', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'moov', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'mdat', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'moof', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'styp', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'sidx', maxSearchLength: 128)) return false;

  return _looksMostlyPrintableText(bytes);
}

bool downloadedBytesLookLikeErrorPayload(List<int> bytes) {
  final text = _decodePrefix(bytes);
  return looksLikeHtmlPayload(text) || looksLikeJsonErrorPayload(text);
}

bool downloadedVideoPrefixHasInvalidPayload(List<int> bytes) {
  if (downloadedBytesLookLikeErrorPayload(bytes)) return true;

  final text = _decodePrefix(bytes).trimLeft().toLowerCase();
  if (text.startsWith('#extm3u')) return true;
  if (_containsAscii(bytes, 'ftyp', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'moov', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'mdat', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'moof', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'styp', maxSearchLength: 128)) return false;
  if (_containsAscii(bytes, 'sidx', maxSearchLength: 128)) return false;

  return _looksMostlyPrintableText(bytes);
}

Future<List<int>> _readPrefix(File file, int fileLength) async {
  final randomAccessFile = await file.open();
  try {
    return randomAccessFile.read(min<int>(fileLength, 2048));
  } finally {
    await randomAccessFile.close();
  }
}

String _decodePrefix(List<int> bytes) {
  return utf8.decode(bytes, allowMalformed: true);
}

bool _containsAscii(
  List<int> bytes,
  String needle, {
  required int maxSearchLength,
}) {
  final needleBytes = ascii.encode(needle);
  final maxStart = min(bytes.length, maxSearchLength) - needleBytes.length;
  if (maxStart < 0) return false;

  for (var i = 0; i <= maxStart; i++) {
    var matched = true;
    for (var j = 0; j < needleBytes.length; j++) {
      if (bytes[i + j] != needleBytes[j]) {
        matched = false;
        break;
      }
    }
    if (matched) return true;
  }
  return false;
}

bool _looksMostlyPrintableText(List<int> bytes) {
  if (bytes.isEmpty) return false;
  var printable = 0;
  final sampleLength = min(bytes.length, 256);
  for (var i = 0; i < sampleLength; i++) {
    final byte = bytes[i];
    if (byte == 9 || byte == 10 || byte == 13 || (byte >= 32 && byte <= 126)) {
      printable++;
    }
  }
  return printable / sampleLength > 0.9;
}
