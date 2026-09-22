import 'package:flutter/material.dart';

/// The four user-selectable Elder Brother visual systems.
enum AppThemePreset { focus, day, night, violet }

extension AppThemePresetX on AppThemePreset {
  String get storageValue => switch (this) {
    AppThemePreset.focus => 'focus',
    AppThemePreset.day => 'day',
    AppThemePreset.night => 'night',
    AppThemePreset.violet => 'violet',
  };

  Brightness get brightness => switch (this) {
    AppThemePreset.focus || AppThemePreset.night => Brightness.dark,
    AppThemePreset.day || AppThemePreset.violet => Brightness.light,
  };

  static AppThemePreset? fromStorage(Object? raw) => switch (raw?.toString()) {
    'focus' => AppThemePreset.focus,
    'day' => AppThemePreset.day,
    'night' => AppThemePreset.night,
    'violet' => AppThemePreset.violet,
    // Migrate the previous two-value preference.
    'dark' => AppThemePreset.focus,
    'light' => AppThemePreset.day,
    _ => null,
  };
}
