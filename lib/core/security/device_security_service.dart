import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

@immutable
class DeviceSecurityStatus {
  const DeviceSecurityStatus({
    required this.isRooted,
    required this.isJailbroken,
    required this.isEmulator,
    required this.isDebugBuild,
    required this.isReleaseBuild,
    required this.assessmentAvailable,
  });

  final bool isRooted;
  final bool isJailbroken;
  final bool isEmulator;
  final bool isDebugBuild;
  final bool isReleaseBuild;
  final bool assessmentAvailable;

  bool get isCompromised => isRooted || isJailbroken || isEmulator;

  factory DeviceSecurityStatus.safeFallback() => DeviceSecurityStatus(
    isRooted: false,
    isJailbroken: false,
    isEmulator: false,
    isDebugBuild: kDebugMode,
    isReleaseBuild: kReleaseMode,
    assessmentAvailable: false,
  );

  factory DeviceSecurityStatus.fromPlatform(Map<Object?, Object?> values) {
    return DeviceSecurityStatus(
      isRooted: values['isRooted'] == true,
      isJailbroken: values['isJailbroken'] == true,
      isEmulator: values['isEmulator'] == true,
      isDebugBuild: kDebugMode,
      isReleaseBuild: kReleaseMode,
      assessmentAvailable: true,
    );
  }
}

@lazySingleton
class DeviceSecurityService {
  DeviceSecurityService() : _channel = const MethodChannel(_channelName);

  @visibleForTesting
  DeviceSecurityService.forTesting(MethodChannel channel) : _channel = channel;

  static const _channelName = 'elder_brother/device_security';

  final MethodChannel _channel;
  Future<DeviceSecurityStatus>? _cachedAssessment;

  Future<DeviceSecurityStatus> assess() =>
      _cachedAssessment ??= _assessPlatform();

  Future<DeviceSecurityStatus> _assessPlatform() async {
    try {
      final values = await _channel.invokeMapMethod<Object?, Object?>(
        'assessDevice',
      );
      if (values == null) return DeviceSecurityStatus.safeFallback();
      return DeviceSecurityStatus.fromPlatform(values);
    } on PlatformException catch (error) {
      if (kDebugMode) {
        debugPrint('Device security assessment failed: ${error.code}');
      }
      return DeviceSecurityStatus.safeFallback();
    } on MissingPluginException {
      if (kDebugMode) {
        debugPrint('Device security assessment is unavailable.');
      }
      return DeviceSecurityStatus.safeFallback();
    }
  }
}
