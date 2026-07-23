import 'package:common_package/common_package.dart';

/// SharedPreferences keys and helpers for auth session routing.
abstract final class AuthSession {
  static const String tokenKey = 'token';
  static const String needsVerifyKey = 'needs_verify';
  static const String verifyPhoneKey = 'verify_phone';
  static const String fcmTokenKey = 'fcm_token';

  static bool get hasToken {
    final token = SharedPreferencesHelper.getData(key: tokenKey);
    if (token == null) return false;
    return token.toString().trim().isNotEmpty;
  }

  static bool get needsVerify {
    final value = SharedPreferencesHelper.getData(key: needsVerifyKey);
    return value == true;
  }

  static String? get verifyPhone {
    final phone = SharedPreferencesHelper.getData(key: verifyPhoneKey);
    if (phone == null) return null;
    final trimmed = phone.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static Future<void> saveToken(String token) async {
    await SharedPreferencesHelper.saveData(key: tokenKey, value: token);
  }

  static Future<void> setNeedsVerify({required String phone}) async {
    await SharedPreferencesHelper.saveData(key: needsVerifyKey, value: true);
    await SharedPreferencesHelper.saveData(key: verifyPhoneKey, value: phone);
  }

  static Future<void> clearNeedsVerify() async {
    await SharedPreferencesHelper.removeData(key: needsVerifyKey);
    await SharedPreferencesHelper.removeData(key: verifyPhoneKey);
  }
}
