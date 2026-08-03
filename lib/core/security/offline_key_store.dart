import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class OfflineKeyStore {
  OfflineKeyStore(this._storage);

  final FlutterSecureStorage _storage;
  String _keyName(String downloadId) => 'elder.offline.key.$downloadId';

  Future<void> write(String downloadId, List<int> keyBytes) {
    return _storage.write(
      key: _keyName(downloadId),
      value: base64Encode(keyBytes),
    );
  }

  Future<List<int>?> read(String downloadId) async {
    final value = await _storage.read(key: _keyName(downloadId));
    return value == null ? null : base64Decode(value);
  }

  Future<void> delete(String downloadId) {
    return _storage.delete(key: _keyName(downloadId));
  }
}
