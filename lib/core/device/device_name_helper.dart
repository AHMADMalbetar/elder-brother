import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';

abstract final class DeviceNameHelper {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  static Future<String> resolve() async {
    try {
      if (Platform.isAndroid) return await _androidDeviceName();
      if (Platform.isIOS) return await _iosDeviceName();
    } catch (_) {
      return _fallbackName();
    }

    return _fallbackName();
  }

  static Future<String> _androidDeviceName() async {
    final info = await _deviceInfo.androidInfo;
    return _joinParts([info.manufacturer, info.model]) ?? 'Android phone';
  }

  static Future<String> _iosDeviceName() async {
    final info = await _deviceInfo.iosInfo;
    return _joinParts([info.name, info.model]) ?? 'iOS phone';
  }

  static String _fallbackName() {
    if (Platform.isIOS) return 'iOS phone';
    if (Platform.isAndroid) return 'Android phone';
    return 'Device';
  }

  static String? _joinParts(Iterable<String?> parts) {
    final values = <String>[];

    for (final part in parts) {
      final value = part?.trim();
      if (value == null || value.isEmpty || value.toLowerCase() == 'unknown') {
        continue;
      }
      if (values.any(
        (existing) => existing.toLowerCase() == value.toLowerCase(),
      )) {
        continue;
      }
      values.add(value);
    }

    if (values.isEmpty) return null;
    return values.join(' ');
  }
}
