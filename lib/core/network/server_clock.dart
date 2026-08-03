import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ServerClock {
  ServerClock(this._storage);

  static const _offsetKey = 'elder.server_clock_offset_ms';
  final FlutterSecureStorage _storage;
  Duration _offset = Duration.zero;
  bool _loaded = false;

  Duration get offset => _offset;

  Future<void> load() async {
    if (_loaded) return;
    final raw = await _storage.read(key: _offsetKey);
    final milliseconds = int.tryParse(raw ?? '');
    if (milliseconds != null) {
      _offset = Duration(milliseconds: milliseconds);
    }
    _loaded = true;
  }

  DateTime now() => DateTime.now().toUtc().add(_offset);

  Future<void> update(DateTime serverTime) async {
    final normalized = serverTime.toUtc();
    _offset = normalized.difference(DateTime.now().toUtc());
    _loaded = true;
    await _storage.write(
      key: _offsetKey,
      value: _offset.inMilliseconds.toString(),
    );
  }

  Future<void> updateFromEnvelope(Map<String, dynamic> envelope) async {
    final raw = envelope['server_time']?.toString();
    if (raw == null) return;
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) await update(parsed);
  }
}
