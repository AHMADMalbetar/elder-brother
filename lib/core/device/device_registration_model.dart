class DeviceRegistrationModel {
  const DeviceRegistrationModel({required this.deviceId, this.serverTime});

  final String deviceId;
  final DateTime? serverTime;

  factory DeviceRegistrationModel.fromJson(dynamic json) {
    final data = _dataMap(json);
    return DeviceRegistrationModel(
      deviceId:
          data['device_id']?.toString() ?? data['deviceId']?.toString() ?? '',
      serverTime: _asDateTime(data['server_time'] ?? data['serverTime']),
    );
  }
}

Map<String, dynamic> _dataMap(dynamic json) {
  if (json is! Map) return const {};
  final map = Map<String, dynamic>.from(json);
  final data = map['data'];
  return data is Map ? Map<String, dynamic>.from(data) : map;
}

DateTime? _asDateTime(dynamic value) {
  if (value is DateTime) return value;
  if (value == null) return null;
  return DateTime.tryParse(value.toString());
}
