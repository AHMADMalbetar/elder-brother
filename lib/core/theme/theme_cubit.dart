import 'package:common_package/common_package.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Persists and exposes [ThemeMode] (dark default; light opt-in).
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(_readInitial());

  static const preferenceKey = 'theme_mode';

  static ThemeMode _readInitial() {
    final raw = SharedPreferencesHelper.getData(key: preferenceKey);
    if (raw == 'light') return ThemeMode.light;
    return ThemeMode.dark;
  }

  Future<void> setDark(bool isDark) async {
    final mode = isDark ? ThemeMode.dark : ThemeMode.light;
    emit(mode);
    await SharedPreferencesHelper.saveData(
      key: preferenceKey,
      value: mode == ThemeMode.light ? 'light' : 'dark',
    );
  }

  Future<void> toggle() => setDark(state != ThemeMode.dark);
}
