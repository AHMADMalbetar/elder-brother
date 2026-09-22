import 'package:common_package/common_package.dart';

import '../../features/auth/domain/auth_session.dart';
import '../app_config.dart';
import '../localization/app_locale_storage.dart';

const _responseOnlyHeaderNames = {
  'accept-ranges',
  'age',
  'cache-control',
  'content-disposition',
  'content-length',
  'content-range',
  'content-type',
  'date',
  'etag',
  'expires',
  'last-modified',
  'pragma',
  'server',
  'vary',
};

Map<String, String> buildMediaRequestHeaders({
  required String url,
  Map<String, String> sourceHeaders = const {},
  String accept = '*/*',
}) {
  final headers = <String, String>{};
  sourceHeaders.forEach((key, value) {
    final name = key.trim();
    final headerValue = value.trim();
    if (name.isEmpty || headerValue.isEmpty) return;
    if (_responseOnlyHeaderNames.contains(name.toLowerCase())) return;
    headers[name] = headerValue;
  });

  _putHeaderIfAbsent(
    headers,
    'Accept-Language',
    AppLocaleStorage.currentLanguageCode(),
  );
  _putHeaderIfAbsent(headers, 'Accept', accept);

  final token = _tokenForSameAppHost(url);
  if (token != null) {
    _putHeaderIfAbsent(headers, 'Authorization', 'Bearer $token');
  }

  return headers;
}

String? _tokenForSameAppHost(String url) {
  final mediaHost = Uri.tryParse(url)?.host.toLowerCase();
  final appHost = Uri.tryParse(AppConfig.baseUrl)?.host.toLowerCase();
  if (mediaHost == null || appHost == null || mediaHost != appHost) {
    return null;
  }

  final token = SharedPreferencesHelper.getData(
    key: AuthSession.tokenKey,
  )?.toString().trim();
  return token == null || token.isEmpty ? null : token;
}

void _putHeaderIfAbsent(
  Map<String, String> headers,
  String name,
  String value,
) {
  final exists = headers.keys.any(
    (key) => key.toLowerCase() == name.toLowerCase(),
  );
  if (!exists) headers[name] = value;
}
