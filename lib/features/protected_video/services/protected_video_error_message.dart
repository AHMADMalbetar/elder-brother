import 'package:easy_localization/easy_localization.dart';

import '../../../core/network/api_exception.dart';

String protectedVideoErrorMessage(Object error) {
  if (error is ApiException) {
    if (error.statusCode == 401) {
      return 'protected_video.session_expired'.tr();
    }
    if (error.reason == 'SUBSCRIPTION_REQUIRED') {
      return 'protected_video.subscription_required'.tr();
    }
    if (error.reason == 'DEVICE_NOT_REGISTERED') {
      return 'protected_video.device_not_registered'.tr();
    }
    if (error.reason == 'DEVICE_REVOKED') {
      return 'protected_video.device_revoked'.tr();
    }
    if (error.reason == 'OFFLINE_DOWNLOAD_REVOKED') {
      return 'protected_video.download_revoked'.tr();
    }
    if (error.reason == 'OFFLINE_LICENSE_EXPIRED') {
      return 'protected_video.license_expired'.tr();
    }
    if (error.isAmbiguousCreateFailure) {
      return 'protected_video.ambiguous_create'.tr();
    }
    if (error.code == 'VALIDATION_ERROR') {
      return 'protected_video.validation_error'.tr();
    }
  }

  final text = error.toString();
  if (text.contains('FILE_SHA256_MISMATCH') ||
      text.contains('FILE_SIZE_MISMATCH')) {
    return 'protected_video.integrity_failed'.tr();
  }
  if (text.contains('OFFLINE_LICENSE_EXPIRED')) {
    return 'protected_video.license_expired'.tr();
  }
  if (text.contains('subscription_expired')) {
    return 'protected_video.subscription_expired'.tr();
  }
  if (text.contains('device_revoked')) {
    return 'protected_video.device_revoked_deleted'.tr();
  }
  if (text.contains('account_disabled')) {
    return 'protected_video.account_disabled'.tr();
  }
  if (text.contains('subscription_revoked')) {
    return 'protected_video.subscription_revoked'.tr();
  }
  if (text.contains('OFFLINE_KEY_MISSING')) {
    return 'protected_video.key_missing'.tr();
  }
  return 'protected_video.generic_error'.tr();
}
