import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Local, deterministic typography for Arabic and English.
///
/// The app expects licensed font files to be supplied under assets/fonts. The
/// family names and fallbacks are declared here so the UI is ready even while
/// those release assets are being added.
abstract final class AppTypography {
  static TextTheme build({required Locale locale, required AppColors colors}) {
    final isArabic = locale.languageCode == 'ar';
    final primary = isArabic ? 'SimplifiedArabic' : 'ProximaNova';
    final fallback = isArabic ? 'ProximaNova' : 'SimplifiedArabic';

    TextStyle style({
      required double size,
      required FontWeight weight,
      required double height,
      Color? color,
    }) {
      final normalizedWeight = isArabic
          ? _arabicWeight(weight)
          : (weight == FontWeight.w200 ? FontWeight.w300 : weight);
      return TextStyle(
        fontFamily: primary,
        fontFamilyFallback: <String>[fallback, 'sans-serif'],
        fontSize: size,
        fontWeight: normalizedWeight,
        height: height,
        color: color ?? colors.onSurface,
      );
    }

    return TextTheme(
      displayLarge: style(size: 40, weight: FontWeight.w400, height: 1.12),
      displayMedium: style(size: 35, weight: FontWeight.w400, height: 1.15),
      displaySmall: style(size: 30, weight: FontWeight.w400, height: 1.20),
      headlineLarge: style(size: 25, weight: FontWeight.w400, height: 1.25),
      headlineMedium: style(size: 23, weight: FontWeight.w400, height: 1.28),
      headlineSmall: style(size: 21, weight: FontWeight.w300, height: 1.30),
      titleLarge: style(size: 22, weight: FontWeight.w700, height: 1.27),
      titleMedium: style(size: 20, weight: FontWeight.w700, height: 1.50),
      titleSmall: style(size: 18, weight: FontWeight.w500, height: 1.40),
      bodyLarge: style(size: 17, weight: FontWeight.w500, height: 1.40),
      bodyMedium: style(size: 16, weight: FontWeight.w400, height: 1.30),
      bodySmall: style(size: 15, weight: FontWeight.w400, height: 1.45),
      labelLarge: style(size: 14, weight: FontWeight.w300, height: 1.50),
      labelMedium: style(size: 12, weight: FontWeight.w300, height: 1.40),
      labelSmall: style(size: 10, weight: FontWeight.w300, height: 1.30),
    );
  }

  static TextTheme darkTextTheme({Locale locale = const Locale('ar')}) =>
      build(locale: locale, colors: AppColors.focus);

  static TextTheme lightTextTheme({Locale locale = const Locale('ar')}) =>
      build(locale: locale, colors: AppColors.day);

  static FontWeight _arabicWeight(FontWeight requested) {
    final value = requested.value;
    return value >= FontWeight.w500.value ? FontWeight.w700 : FontWeight.w400;
  }
}
