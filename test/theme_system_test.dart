import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:elder_brother/core/branding/app_brand_logo.dart';
import 'package:elder_brother/core/theme/app_colors.dart';
import 'package:elder_brother/core/theme/app_theme.dart';
import 'package:elder_brother/core/theme/app_theme_preset.dart';
import 'package:elder_brother/core/theme/app_typography.dart';

void main() {
  test('in-app logo follows the four visual themes', () {
    expect(
      AppBrandLogo.assetFor(AppThemePreset.focus),
      'assets/branding/app_logos/focus.png',
    );
    expect(
      AppBrandLogo.assetFor(AppThemePreset.day),
      'assets/branding/app_logos/day.png',
    );
    expect(
      AppBrandLogo.assetFor(AppThemePreset.night),
      'assets/branding/app_logos/night.png',
    );
    expect(
      AppBrandLogo.assetFor(AppThemePreset.violet),
      'assets/branding/app_logos/day.png',
    );
  });

  test('theme preference migration maps legacy values', () {
    expect(AppThemePresetX.fromStorage('dark'), AppThemePreset.focus);
    expect(AppThemePresetX.fromStorage('light'), AppThemePreset.day);
    expect(AppThemePresetX.fromStorage('night'), AppThemePreset.night);
    expect(AppThemePresetX.fromStorage('violet'), AppThemePreset.violet);
    expect(AppThemePresetX.fromStorage('unknown'), isNull);
  });

  test('the four palettes expose the requested anchor colors', () {
    expect(AppColors.focus.background, const Color(0xFF1B1A17));
    expect(AppColors.focus.primary, const Color(0xFFF0A500));
    expect(AppColors.focus.secondary, const Color(0xFFE6D5B8));
    expect(AppColors.day.background, const Color(0xFFF1F5F9));
    expect(AppColors.day.primary, const Color(0xFF16325B));
    expect(AppColors.day.secondary, const Color(0xFF227B94));
    expect(AppColors.night.background, const Color(0xFF1E293B));
    expect(AppColors.night.primary, const Color(0xFFA2D2C8));
    expect(AppColors.night.secondary, const Color(0xFFF1F5F9));
    expect(AppColors.violet.background, const Color(0xFFF6F4F9));
    expect(AppColors.violet.primary, const Color(0xFF2D233C));
  });

  test('preset themes expose the correct brightness', () {
    expect(
      AppTheme.forPreset(AppThemePreset.focus).brightness,
      Brightness.dark,
    );
    expect(AppTheme.forPreset(AppThemePreset.day).brightness, Brightness.light);
    expect(
      AppTheme.forPreset(AppThemePreset.night).brightness,
      Brightness.dark,
    );
    expect(
      AppTheme.forPreset(AppThemePreset.violet).brightness,
      Brightness.light,
    );
  });

  test('typography switches primary family by locale', () {
    final arabic = AppTypography.build(
      locale: const Locale('ar'),
      colors: AppColors.focus,
    );
    final english = AppTypography.build(
      locale: const Locale('en'),
      colors: AppColors.day,
    );

    expect(arabic.bodyMedium?.fontFamily, 'SimplifiedArabic');
    expect(english.bodyMedium?.fontFamily, 'ProximaNova');
    expect(arabic.bodyLarge?.fontWeight, FontWeight.w700);
    expect(arabic.bodyMedium?.fontWeight, FontWeight.w400);
  });
}
