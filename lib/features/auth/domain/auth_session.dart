import 'dart:convert';

import 'package:common_package/common_package.dart';
import 'package:crypto/crypto.dart';

/// SharedPreferences keys and helpers for auth session routing.
abstract final class AuthSession {
  static const String tokenKey = 'token';
  static const String needsVerifyKey = 'needs_verify';
  static const String verifyPhoneKey = 'verify_phone';
  static const String needsAdminApprovalKey = 'needs_admin_approval';
  static const String lastKnownAccountStatusKey = 'last_known_account_status';
  static const String lastKnownAccountTokenHashKey =
      'last_known_account_token_hash';
  static const String fcmTokenKey = 'fcm_token';
  static const String activeOwnerHashKey = 'active_study_space_owner_hash';

  static bool get hasToken {
    final token = SharedPreferencesHelper.getData(key: tokenKey);
    if (token == null) return false;
    return token.toString().trim().isNotEmpty;
  }

  static String? getDataString(String key) {
    final value = SharedPreferencesHelper.getData(key: key);
    if (value == null) return null;
    final trimmed = value.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String? get lastKnownAccountStatus {
    final token = getDataString(tokenKey);
    final status = getDataString(lastKnownAccountStatusKey);
    final tokenHash = getDataString(lastKnownAccountTokenHashKey);
    if (token == null || tokenHash == null || status == null) return null;
    if (sha256.convert(utf8.encode(token)).toString() != tokenHash) return null;
    return const {'approved', 'pending', 'rejected'}.contains(status)
        ? status
        : null;
  }

  static bool get needsVerify {
    final value = SharedPreferencesHelper.getData(key: needsVerifyKey);
    return value == true;
  }

  static bool get needsAdminApproval {
    final value = SharedPreferencesHelper.getData(key: needsAdminApprovalKey);
    return value == true;
  }

  static String? get verifyPhone {
    final phone = SharedPreferencesHelper.getData(key: verifyPhoneKey);
    if (phone == null) return null;
    final trimmed = phone.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  /// Namespace for local-only data owned by the currently signed-in account.
  static String? get activeOwnerHash {
    final value = SharedPreferencesHelper.getData(key: activeOwnerHashKey);
    if (value == null) return null;
    final trimmed = value.toString().trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static String normalizePhone(String phone) {
    var value = phone.trim();
    const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
    for (var i = 0; i < arabicDigits.length; i++) {
      value = value.replaceAll(arabicDigits[i], '$i');
    }
    var digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('00')) digits = digits.substring(2);
    if (digits.startsWith('0') && digits.length == 10) {
      digits = '963${digits.substring(1)}';
    } else if (digits.length == 9 && digits.startsWith('9')) {
      digits = '963$digits';
    }
    return digits;
  }

  static String ownerHashForPhone(String phone) {
    final normalized = normalizePhone(phone);
    if (normalized.isEmpty) return '';
    return sha256.convert(utf8.encode(normalized)).toString();
  }

  static Future<void> setActiveOwnerFromPhone(String phone) async {
    final hash = ownerHashForPhone(phone);
    if (hash.isEmpty) return;
    await SharedPreferencesHelper.saveData(
      key: activeOwnerHashKey,
      value: hash,
    );
  }

  static Future<void> clearActiveOwner() async {
    await SharedPreferencesHelper.removeData(key: activeOwnerHashKey);
  }

  static Future<void> saveToken(String token) async {
    final previous = getDataString(tokenKey);
    await SharedPreferencesHelper.saveData(key: tokenKey, value: token);
    // Clear a cache left behind by any different or missing previous
    // session.  The status hash is token-bound, but removing stale values
    // here also prevents an old cache from surviving a fresh login after a
    // partial logout or storage restore.
    if (previous != token) {
      await clearLastKnownAccountStatus();
    }
  }

  /// Stores a server-confirmed account state for transient offline starts.
  /// The token hash prevents a previous account's state being reused.
  static Future<void> saveLastKnownAccountStatus(String status) async {
    final token = getDataString(tokenKey);
    if (token == null || token.isEmpty) return;
    final normalized = status.trim().toLowerCase();
    if (!const {'approved', 'pending', 'rejected'}.contains(normalized)) {
      return;
    }
    await SharedPreferencesHelper.saveData(
      key: lastKnownAccountStatusKey,
      value: normalized,
    );
    await SharedPreferencesHelper.saveData(
      key: lastKnownAccountTokenHashKey,
      value: sha256.convert(utf8.encode(token)).toString(),
    );
  }

  static Future<void> clearLastKnownAccountStatus() async {
    await SharedPreferencesHelper.removeData(key: lastKnownAccountStatusKey);
    await SharedPreferencesHelper.removeData(key: lastKnownAccountTokenHashKey);
  }

  static Future<void> setNeedsVerify({required String phone}) async {
    await SharedPreferencesHelper.saveData(key: needsVerifyKey, value: true);
    await SharedPreferencesHelper.saveData(key: verifyPhoneKey, value: phone);
  }

  static Future<void> clearNeedsVerify() async {
    await SharedPreferencesHelper.removeData(key: needsVerifyKey);
    await SharedPreferencesHelper.removeData(key: verifyPhoneKey);
  }

  static Future<void> setNeedsAdminApproval() async {
    await SharedPreferencesHelper.saveData(
      key: needsAdminApprovalKey,
      value: true,
    );
  }

  static Future<void> clearNeedsAdminApproval() async {
    await SharedPreferencesHelper.removeData(key: needsAdminApprovalKey);
  }

  static Future<void> clearSession() async {
    await SharedPreferencesHelper.removeData(key: tokenKey);
    await clearLastKnownAccountStatus();
    await clearNeedsVerify();
    await clearNeedsAdminApproval();
    await clearActiveOwner();
  }
}
