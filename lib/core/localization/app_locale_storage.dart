import 'package:common_package/common_package.dart';

abstract final class AppLocaleStorage {
  static const String localeKey = 'app_locale';

  static String currentLanguageCode() {
    final raw = SharedPreferencesHelper.getData(key: localeKey)?.toString();
    final normalized = _normalize(raw);
    return normalized ?? 'ar';
  }

  static Future<void> saveLanguageCode(String languageCode) async {
    final normalized = _normalize(languageCode) ?? 'ar';
    await SharedPreferencesHelper.saveData(key: localeKey, value: normalized);
  }

  static String? _normalize(String? value) {
    final language = value?.trim().toLowerCase();
    if (language == null || language.isEmpty) return null;
    return language.startsWith('en') ? 'en' : 'ar';
  }
}
