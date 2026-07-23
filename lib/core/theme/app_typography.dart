import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Imperial Mentorship typography — Cairo (display/headline) + Tajawal (rest).
abstract final class AppTypography {
  static TextTheme darkTextTheme() => _build(AppColors.dark.onSurface);

  static TextTheme lightTextTheme() => _build(AppColors.light.onSurface);

  static TextTheme _build(Color defaultColor) {
    final cairo = GoogleFonts.cairoTextTheme();
    final tajawal = GoogleFonts.tajawalTextTheme();

    TextStyle cairoStyle({
      required double size,
      required FontWeight weight,
      required double height,
      Color? color,
    }) {
      return cairo.bodyMedium!.copyWith(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: color ?? defaultColor,
      );
    }

    TextStyle tajawalStyle({
      required double size,
      required FontWeight weight,
      required double height,
      Color? color,
    }) {
      return tajawal.bodyMedium!.copyWith(
        fontSize: size,
        fontWeight: weight,
        height: height,
        color: color ?? defaultColor,
      );
    }

    return TextTheme(
      displayLarge: cairoStyle(size: 40, weight: FontWeight.w400, height: 1.12),
      displayMedium: cairoStyle(size: 35, weight: FontWeight.w400, height: 1.15),
      displaySmall: cairoStyle(size: 30, weight: FontWeight.w400, height: 1.20),
      headlineLarge: cairoStyle(size: 25, weight: FontWeight.w400, height: 1.25),
      headlineMedium: cairoStyle(size: 23, weight: FontWeight.w400, height: 1.28),
      headlineSmall: cairoStyle(size: 21, weight: FontWeight.w200, height: 1.30),
      titleLarge: tajawalStyle(size: 22, weight: FontWeight.w700, height: 1.27),
      titleMedium: tajawalStyle(size: 20, weight: FontWeight.w700, height: 1.50),
      titleSmall: tajawalStyle(size: 18, weight: FontWeight.w500, height: 1.40),
      bodyLarge: tajawalStyle(size: 17, weight: FontWeight.w500, height: 1.40),
      bodyMedium: tajawalStyle(size: 16, weight: FontWeight.w400, height: 1.30),
      bodySmall: tajawalStyle(size: 15, weight: FontWeight.w400, height: 1.45),
      labelLarge: tajawalStyle(size: 14, weight: FontWeight.w300, height: 1.50),
      labelMedium: tajawalStyle(size: 12, weight: FontWeight.w300, height: 1.40),
      labelSmall: tajawalStyle(size: 10, weight: FontWeight.w300, height: 1.30),
    );
  }
}
