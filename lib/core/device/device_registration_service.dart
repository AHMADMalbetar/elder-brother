import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../network/api_endpoints.dart';
import 'device_identity_service.dart';
import 'device_name_helper.dart';
import 'device_registration_model.dart';

@lazySingleton
class DeviceRegistrationService with HandlingApiManager {
  DeviceRegistrationService({
    required this.dioNetwork,
    required this.deviceIdentityService,
  });

  final DioNetwork dioNetwork;
  final DeviceIdentityService deviceIdentityService;

  Future<DeviceRegistrationModel> registerDevice() async {
    final deviceId = await deviceIdentityService.getOrCreateDeviceId();
    return wrapHandlingApi(
      tryCall: () async => dioNetwork.postData(
        endPoint: ApiEndpoints.registerDevice,
        data: {
          'device_id': deviceId,
          'platform': deviceIdentityService.platform,
          'app_version': deviceIdentityService.appVersion,
          'device_name': await DeviceNameHelper.resolve(),
        },
      ),
      jsonConvert: DeviceRegistrationModel.fromJson,
    );
  }
}
