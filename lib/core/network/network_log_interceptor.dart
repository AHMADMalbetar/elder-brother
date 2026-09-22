import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class NetworkLogInterceptor extends Interceptor {
  NetworkLogInterceptor({void Function(String message)? log})
    : _log = log ?? debugPrint;

  final void Function(String message) _log;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) _log(formatRequest(options));
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) _log(formatResponse(response));
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) _log(formatError(err));
    handler.next(err);
  }

  String formatRequest(RequestOptions options) {
    return [
      'ELDER API REQUEST ${options.method} '
          '${options.baseUrl}${options.uri.path}',
      'Headers: ${_prettyJson(_redactHeaders(options.headers))}',
      'Query: ${_prettyJson(_redactPayload(options.queryParameters))}',
      'Body: ${_prettyJson(_redactPayload(options.data))}',
    ].join('\n');
  }

  String formatResponse(Response response) {
    return [
      'ELDER API RESPONSE [${response.statusCode}] '
          '${response.requestOptions.method} '
          '${response.requestOptions.baseUrl}'
          '${response.requestOptions.uri.path}',
      'Data: ${_prettyJson(_redactPayload(response.data))}',
    ].join('\n');
  }

  String formatError(DioException error) {
    return [
      'ELDER API ERROR ${error.requestOptions.method} '
          '${error.requestOptions.baseUrl}${error.requestOptions.uri.path}',
      'Type: ${error.type.name}',
      'Status: ${error.response?.statusCode}',
      'Response: ${_prettyJson(_redactPayload(error.response?.data))}',
    ].join('\n');
  }

  Map<String, dynamic> _redactHeaders(Map<String, dynamic> headers) {
    return headers.map((key, value) {
      if (_isSensitiveKey(key)) {
        return MapEntry(key, '<redacted>');
      }
      return MapEntry(key, value);
    });
  }

  dynamic _redactPayload(dynamic data) {
    if (data is FormData) return '<multipart-redacted>';
    if (data is String) {
      final uri = Uri.tryParse(data);
      if (uri != null && (uri.scheme == 'http' || uri.scheme == 'https')) {
        return '<redacted-url>';
      }
    }
    if (data is Map) {
      return data.map((key, value) {
        final name = key.toString();
        return MapEntry(
          name,
          _isSensitiveKey(name) ? '<redacted>' : _redactPayload(value),
        );
      });
    }
    if (data is Iterable) return data.map(_redactPayload).toList();
    return data;
  }

  bool _isSensitiveKey(String key) {
    final normalized = key.toLowerCase().replaceAll('-', '_');
    return normalized.contains('password') ||
        normalized.contains('token') ||
        normalized.contains('authorization') ||
        normalized.contains('secret') ||
        normalized.contains('signature') ||
        normalized.contains('cookie') ||
        normalized.contains('otp') ||
        normalized == 'url' ||
        normalized.endsWith('_url') ||
        normalized.contains('encryption_key');
  }

  String _prettyJson(dynamic data) {
    if (data == null) return 'null';
    try {
      final value = data is String ? json.decode(data) : data;
      return const JsonEncoder.withIndent('  ').convert(value);
    } catch (_) {
      return data.toString();
    }
  }
}
