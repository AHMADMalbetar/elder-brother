import 'package:dio/dio.dart';
import 'package:common_package/common_package.dart';

import '../device/device_identity_service.dart';
import '../localization/app_locale_storage.dart';

class AppHeaderInterceptor extends Interceptor {
  AppHeaderInterceptor({DeviceIdentityService? deviceIdentityService})
    : _deviceIdentityService = deviceIdentityService ?? DeviceIdentityService();

  final DeviceIdentityService _deviceIdentityService;

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers['Accept'] = 'application/json';
    options.headers['Accept-Language'] = AppLocaleStorage.currentLanguageCode();
    options.headers['X-App-Version'] = _deviceIdentityService.appVersion;
    options.headers['X-Device-Id'] = await _deviceIdentityService
        .getOrCreateDeviceId();
    final fcmToken = SharedPreferencesHelper.getData(
      key: 'fcm_token',
    )?.toString().trim();
    if (fcmToken != null && fcmToken.isNotEmpty) {
      options.headers['fcm-token'] = fcmToken;
    }

    if (options.data != null && options.data is! FormData) {
      options.contentType = Headers.jsonContentType;
    }

    handler.next(options);
  }
}
