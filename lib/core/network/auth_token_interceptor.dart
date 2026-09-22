import 'package:common_package/common_package.dart';
import 'package:dio/dio.dart';

import '../../features/auth/domain/auth_session.dart';

/// Reads the auth token from prefs on every request so login/OTP tokens
/// are used immediately without rebuilding [DioNetwork].
class AuthTokenInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = SharedPreferencesHelper.getData(key: AuthSession.tokenKey);
    if (token != null) {
      final value = token.toString().trim();
      if (value.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $value';
      }
    }
    handler.next(options);
  }
}
