import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

class OfflineVideoSecret {
  const OfflineVideoSecret({required this.encKey, required this.macKey});

  final List<int> encKey;
  final List<int> macKey;
}

@lazySingleton
class OfflineVideoSecretStore {
  OfflineVideoSecretStore() : _secureStorage = const FlutterSecureStorage();

  OfflineVideoSecretStore.forTesting({FlutterSecureStorage? secureStorage})
    : _secureStorage = secureStorage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _secureStorage;

  Future<void> write({
    required String downloadId,
    required List<int> encKey,
    required List<int> macKey,
  }) {
    return _secureStorage.write(
      key: _key(downloadId),
      value: jsonEncode({
        'enc_key_base64': base64Encode(encKey),
        'mac_key_base64': base64Encode(macKey),
      }),
    );
  }

  Future<OfflineVideoSecret?> read(String downloadId) async {
    final value = await _secureStorage.read(key: _key(downloadId));
    if (value == null || value.isEmpty) return null;

    final decoded = jsonDecode(value);
    if (decoded is! Map) return null;
    final encKey = decoded['enc_key_base64']?.toString();
    final macKey = decoded['mac_key_base64']?.toString();
    if (encKey == null || macKey == null) return null;

    return OfflineVideoSecret(
      encKey: base64Decode(encKey),
      macKey: base64Decode(macKey),
    );
  }

  Future<void> delete(String downloadId) {
    return _secureStorage.delete(key: _key(downloadId));
  }

  static String _key(String downloadId) => 'offline_video_secret:$downloadId';
}
