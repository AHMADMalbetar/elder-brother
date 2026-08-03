import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException({
    required this.message,
    this.statusCode,
    this.code,
    this.reason,
    this.errors = const <String, List<String>>{},
    this.isAmbiguousCreateFailure = false,
  });

  final String message;
  final int? statusCode;
  final String? code;
  final String? reason;
  final Map<String, List<String>> errors;

  /// True when an offline-license create request may have reached the server
  /// but no response was received. The caller must not blindly retry it.
  final bool isAmbiguousCreateFailure;

  bool get isUnauthorized => statusCode == 401;
  bool get isPermanentRevocation =>
      reason == 'OFFLINE_DOWNLOAD_REVOKED' ||
      reason == 'DEVICE_REVOKED' ||
      reason == 'OFFLINE_LICENSE_EXPIRED' ||
      reason == 'OFFLINE_DOWNLOAD_NOT_FOUND' ||
      reason == 'ACCOUNT_DISABLED' ||
      reason == 'SUBSCRIPTION_REVOKED' ||
      reason == 'SUBSCRIPTION_EXPIRED' ||
      statusCode == 404;

  factory ApiException.fromDio(
    DioException error, {
    bool offlineCreateRequest = false,
  }) {
    final response = error.response;
    final body = response?.data;
    String? code;
    String? reason;
    var message = error.message ?? 'Network request failed';
    var errors = const <String, List<String>>{};

    if (body is Map) {
      code = body['code']?.toString();
      final rawMessage = body['message']?.toString();
      if (rawMessage != null && rawMessage.isNotEmpty) {
        message = rawMessage;
        reason = rawMessage;
      }
      final rawErrors = body['errors'];
      if (rawErrors is Map) {
        errors = rawErrors.map<String, List<String>>((key, value) {
          final messages = value is List
              ? value.map((item) => item.toString()).toList(growable: false)
              : <String>[value.toString()];
          return MapEntry(key.toString(), messages);
        });
      }
    }

    final ambiguous = offlineCreateRequest &&
        response == null &&
        (error.type == DioExceptionType.connectionTimeout ||
            error.type == DioExceptionType.sendTimeout ||
            error.type == DioExceptionType.receiveTimeout ||
            error.type == DioExceptionType.connectionError ||
            error.type == DioExceptionType.unknown);

    return ApiException(
      message: message,
      statusCode: response?.statusCode,
      code: code,
      reason: reason,
      errors: errors,
      isAmbiguousCreateFailure: ambiguous,
    );
  }

  @override
  String toString() => 'ApiException($statusCode, $code, $reason, $message)';
}
