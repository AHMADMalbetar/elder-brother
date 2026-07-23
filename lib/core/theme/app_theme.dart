import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_typography.dart';

/// Light and dark [ThemeData] matching Stitch Imperial Mentorship / Imperial Light.
abstract final class AppTheme {
  static const double radiusButton = 12;
  static const double radiusInput = 12;
  static const double radiusCard = 16;
  static const double radiusModalTop = 24;
  static const double screenMargin = 12;
  static const double gutter = 16;
  static const double cardPadding = 16;
  static const double touchTarget = 48;

  /// Min height for primary actions; fits [titleMedium] + padding without clipping.
  static const double buttonHeight = 56;

  static ThemeData get dark => _build(
        colors: AppColors.dark,
        brightness: Brightness.dark,
        textTheme: AppTypography.darkTextTheme(),
        systemOverlayStyle: SystemUiOverlayStyle.light,
        primaryButtonForeground: AppColors.dark.brandDark,
        outlinedBorder: AppColors.dark.brandBrown,
        cardElevation: 0,
      );

  static ThemeData get light => _build(
        colors: AppColors.light,
        brightness: Brightness.light,
        textTheme: AppTypography.lightTextTheme(),
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        primaryButtonForeground: AppColors.light.onPrimary,
        outlinedBorder: AppColors.light.brandGold,
        cardElevation: 2,
      );

  static ThemeData _build({
    required AppColors colors,
    required Brightness brightness,
    required TextTheme textTheme,
    required SystemUiOverlayStyle systemOverlayStyle,
    required Color primaryButtonForeground,
    required Color outlinedBorder,
    required double cardElevation,
  }) {
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      primaryContainer: colors.primaryContainer,
      onPrimaryContainer: colors.onPrimaryContainer,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      secondaryContainer: colors.secondaryContainer,
      onSecondaryContainer: colors.onSecondaryContainer,
      tertiary: colors.tertiary,
      onTertiary: colors.onTertiary,
      tertiaryContainer: colors.tertiaryContainer,
      onTertiaryContainer: colors.onTertiaryContainer,
      error: colors.error,
      onError: colors.onError,
      errorContainer: colors.errorContainer,
      onErrorContainer: colors.onErrorContainer,
      surface: colors.surface,
      onSurface: colors.onSurface,
      onSurfaceVariant: colors.onSurfaceVariant,
      outline: colors.outline,
      outlineVariant: colors.outlineVariant,
      shadow: colors.cardShadow,
      scrim: colors.modalScrim,
      inverseSurface: colors.inverseSurface,
      onInverseSurface: colors.inverseOnSurface,
      inversePrimary: colors.inversePrimary,
      surfaceTint: colors.surfaceTint,
      surfaceContainerLowest: colors.surfaceContainerLowest,
      surfaceContainerLow: colors.surfaceContainerLow,
      surfaceContainer: colors.surfaceContainer,
      surfaceContainerHigh: colors.surfaceContainerHigh,
      surfaceContainerHighest: colors.surfaceContainerHighest,
    );

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radiusButton),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.brandDark,
      canvasColor: colors.surface,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      extensions: <ThemeExtension<dynamic>>[colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.brandDark,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        centerTitle: true,
        systemOverlayStyle: systemOverlayStyle,
        titleTextStyle: textTheme.headlineLarge?.copyWith(
          color: colors.textPrimary,
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.surfaceLight,
        elevation: cardElevation,
        shadowColor: colors.cardShadow,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: BorderSide(color: colors.goldBorder30),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primaryContainer,
          foregroundColor: primaryButtonForeground,
          minimumSize: const Size(touchTarget, buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: buttonShape,
          textStyle: textTheme.titleMedium?.copyWith(height: 1.2),
          elevation: 0,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primaryContainer,
          foregroundColor: primaryButtonForeground,
          minimumSize: const Size(touchTarget, buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: buttonShape,
          textStyle: textTheme.titleMedium?.copyWith(height: 1.2),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.textPrimary,
          minimumSize: const Size(touchTarget, buttonHeight),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          side: BorderSide(color: outlinedBorder),
          shape: buttonShape,
          textStyle: textTheme.titleMedium?.copyWith(height: 1.2),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          textStyle: textTheme.titleSmall,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colors.primaryContainer,
        foregroundColor: primaryButtonForeground,
        elevation: 2,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.inputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textSecondary,
        ),
        labelStyle: textTheme.titleSmall?.copyWith(
          color: colors.textSecondary,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: outlinedBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: outlinedBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(
            color: colors.primaryContainer,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusInput),
          borderSide: BorderSide(color: colors.error, width: 2),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.transparent,
        selectedColor: colors.primaryContainer,
        disabledColor: colors.surfaceContainer,
        labelStyle: textTheme.labelMedium?.copyWith(
          color: colors.textPrimary,
        ),
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(
          color: primaryButtonForeground,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: StadiumBorder(
          side: BorderSide(color: outlinedBorder),
        ),
        side: BorderSide(color: outlinedBorder),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.surfaceLight,
        modalBackgroundColor: colors.surfaceLight,
        modalBarrierColor: colors.modalScrim,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(radiusModalTop),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.surfaceLight,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: BorderSide(color: colors.goldBorder30),
        ),
        titleTextStyle: textTheme.headlineMedium?.copyWith(
          color: colors.textPrimary,
        ),
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textSecondary,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.outlineVariant,
        thickness: 1,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors.primaryContainer,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.surfaceContainerHigh,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textPrimary,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusButton),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.surfaceContainerLowest,
        selectedItemColor: colors.primaryContainer,
        unselectedItemColor: colors.textSecondary,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: textTheme.labelMedium,
        unselectedLabelStyle: textTheme.labelMedium,
      ),
      listTileTheme: ListTileThemeData(
        minVerticalPadding: 12,
        iconColor: colors.primary,
        textColor: colors.textPrimary,
        titleTextStyle: textTheme.titleSmall,
        subtitleTextStyle: textTheme.bodySmall?.copyWith(
          color: colors.textSecondary,
        ),
      ),
    );
  }
}
