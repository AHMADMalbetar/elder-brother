import 'dart:convert';

PreferencesModel preferencesModelFromJson(dynamic str) =>
    PreferencesModel.fromJson(str is String ? json.decode(str) : str);

class PreferencesModel {
  PreferencesModel({
    this.locale,
    this.smartNotifications = true,
    this.downloadQuality = 'auto',
  });

  final String? locale;
  final bool smartNotifications;
  final String downloadQuality;

  factory PreferencesModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;
    final value =
        data['smart_notifications'] ?? data['smartNotifications'] ?? true;
    return PreferencesModel(
      locale: data['locale']?.toString(),
      smartNotifications: value == true || value == 1 || value == '1',
      downloadQuality:
          data['download_quality']?.toString() ??
          data['downloadQuality']?.toString() ??
          'auto',
    );
  }

  Map<String, dynamic> toJson() => {
    'locale': locale,
    'smart_notifications': smartNotifications,
    'download_quality': downloadQuality,
  };
}
