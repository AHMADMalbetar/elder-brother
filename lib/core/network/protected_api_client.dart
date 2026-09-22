import 'package:common_package/common_package.dart';
import 'package:dio/dio.dart';

import '../app_config.dart';
import 'server_clock.dart';

class ProtectedApiClient {
  ProtectedApiClient({required ServerClock serverClock})
    : _serverClock = serverClock,
      dio = Dio(
        BaseOptions(
          // Protected-video endpoints are rooted under /api/v1, while the
          // existing DioNetwork endpoints include that prefix themselves.
          baseUrl: AppConfig.protectedBaseUrl,
          connectTimeout: const Duration(seconds: 20),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 20),
          headers: const <String, dynamic>{
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = SharedPreferencesHelper.getData(
            key: 'token',
          )?.toString();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          options.headers['Accept-Language'] =
              SharedPreferencesHelper.getData(key: 'lang')?.toString() ?? 'ar';
          handler.next(options);
        },
        onResponse: (response, handler) async {
          await _updateClock(response.data);
          handler.next(response);
        },
        onError: (error, handler) async {
          await _updateClock(error.response?.data);
          handler.next(error);
        },
      ),
    );
  }

  final Dio dio;
  final ServerClock _serverClock;

  Future<void> _updateClock(Object? data) async {
    if (data is Map<String, dynamic>) {
      await _serverClock.updateFromEnvelope(data);
    } else if (data is Map) {
      await _serverClock.updateFromEnvelope(
        data.map((key, value) => MapEntry(key.toString(), value)),
      );
    }
  }
}
