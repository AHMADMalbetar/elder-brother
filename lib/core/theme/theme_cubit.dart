import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app_theme_preset.dart';

/// Persists and exposes the app's four visual systems.
class ThemeCubit extends Cubit<AppThemePreset> {
  ThemeCubit() : super(_readInitial());

  static const preferenceKey = 'theme_mode';

  bool get hasStoredPreference =>
      SharedPreferencesHelper.getData(key: preferenceKey) != null;

  static AppThemePreset _readInitial() {
    final raw = SharedPreferencesHelper.getData(key: preferenceKey);
    return AppThemePresetX.fromStorage(raw) ?? AppThemePreset.focus;
  }

  Future<void> setPreset(AppThemePreset preset) async {
    emit(preset);
    await SharedPreferencesHelper.saveData(
      key: preferenceKey,
      value: preset.storageValue,
    );
  }

  Future<void> setDark(bool isDark) =>
      setPreset(isDark ? AppThemePreset.focus : AppThemePreset.day);

  Future<void> toggle() => setPreset(
    state == AppThemePreset.day ? AppThemePreset.focus : AppThemePreset.day,
  );
}
