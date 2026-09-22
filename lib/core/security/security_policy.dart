import 'device_security_service.dart';

abstract final class SecurityPolicy {
  /// Development and profile workflows remain available. Production release
  /// builds restrict protected material when a compromise signal is present.
  static bool allowsProtectedContent(DeviceSecurityStatus status) {
    if (!status.isReleaseBuild) return true;
    return !status.isCompromised;
  }
}
