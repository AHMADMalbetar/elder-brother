import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class TrustedClockService {
  TrustedClockService() : _secureStorage = const FlutterSecureStorage();

  TrustedClockService.forTesting({FlutterSecureStorage? secureStorage})
    : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  static const _lastTrustedServerTimeKey = 'last_trusted_server_time';
  static const _rollbackTolerance = Duration(minutes: 2);

  final FlutterSecureStorage _secureStorage;

  Future<void> recordServerTime(DateTime? serverTime) async {
    if (serverTime == null) return;
    final existing = await latestServerTime();
    final normalized = serverTime.toUtc();
    if (existing != null && !normalized.isAfter(existing)) return;
    await _secureStorage.write(
      key: _lastTrustedServerTimeKey,
      value: normalized.toIso8601String(),
    );
  }

  Future<DateTime?> latestServerTime() async {
    final value = await _secureStorage.read(key: _lastTrustedServerTimeKey);
    if (value == null || value.isEmpty) return null;
    return DateTime.tryParse(value)?.toUtc();
  }

  Future<bool> hasClockRollback({DateTime? deviceNow}) async {
    final trusted = await latestServerTime();
    if (trusted == null) return false;
    final now = (deviceNow ?? DateTime.now()).toUtc();
    return now.isBefore(trusted.subtract(_rollbackTolerance));
  }

  Future<DateTime> trustedNow({DateTime? deviceNow}) async {
    final now = (deviceNow ?? DateTime.now()).toUtc();
    final trusted = await latestServerTime();
    if (trusted == null || now.isAfter(trusted)) return now;
    return trusted;
  }

  Future<bool> isExpired(DateTime? expiresAt) async {
    if (expiresAt == null) return false;
    final now = await trustedNow();
    return !now.isBefore(expiresAt.toUtc());
  }

  Future<bool> isRefreshDue(DateTime? refreshAfter) async {
    if (refreshAfter == null) return false;
    final now = await trustedNow();
    return !now.isBefore(refreshAfter.toUtc());
  }
}
