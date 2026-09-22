import 'dart:io';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../app_config.dart';

@lazySingleton
class DeviceIdentityService {
  DeviceIdentityService()
    : _secureStorage = const FlutterSecureStorage(),
      _uuid = const Uuid();

  DeviceIdentityService.forTesting({
    FlutterSecureStorage? secureStorage,
    Uuid? uuid,
  }) : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
       _uuid = uuid ?? const Uuid();

  static const deviceIdKey = 'elder_device_id_v1';

  final FlutterSecureStorage _secureStorage;
  final Uuid _uuid;

  Future<String> getOrCreateDeviceId() async {
    final existing = await _secureStorage.read(key: deviceIdKey);
    final normalized = existing?.trim();
    if (normalized != null && normalized.isNotEmpty) return normalized;

    final created = _uuid.v4();
    await _secureStorage.write(key: deviceIdKey, value: created);
    return created;
  }

  String get platform {
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    return Platform.operatingSystem;
  }

  String get appVersion => AppConfig.appVersion;
}
