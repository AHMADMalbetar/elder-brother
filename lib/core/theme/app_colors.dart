import 'package:flutter/material.dart';

/// Imperial Mentorship color tokens (dark + Imperial Light) as a [ThemeExtension].
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brandGold,
    required this.brandBrown,
    required this.brandDark,
    required this.surfaceLight,
    required this.inputFill,
    required this.primary,
    required this.onPrimary,
    required this.primaryContainer,
    required this.onPrimaryContainer,
    required this.inversePrimary,
    required this.primaryFixed,
    required this.primaryFixedDim,
    required this.onPrimaryFixed,
    required this.onPrimaryFixedVariant,
    required this.secondary,
    required this.onSecondary,
    required this.secondaryContainer,
    required this.onSecondaryContainer,
    required this.secondaryFixed,
    required this.secondaryFixedDim,
    required this.onSecondaryFixed,
    required this.onSecondaryFixedVariant,
    required this.tertiary,
    required this.onTertiary,
    required this.tertiaryContainer,
    required this.onTertiaryContainer,
    required this.tertiaryFixed,
    required this.tertiaryFixedDim,
    required this.onTertiaryFixed,
    required this.onTertiaryFixedVariant,
    required this.error,
    required this.onError,
    required this.errorContainer,
    required this.onErrorContainer,
    required this.success,
    required this.warning,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.surfaceDim,
    required this.surfaceBright,
    required this.surfaceContainerLowest,
    required this.surfaceContainerLow,
    required this.surfaceContainer,
    required this.surfaceContainerHigh,
    required this.surfaceContainerHighest,
    required this.surfaceVariant,
    required this.surfaceTint,
    required this.onSurface,
    required this.onSurfaceVariant,
    required this.inverseSurface,
    required this.inverseOnSurface,
    required this.outline,
    required this.outlineVariant,
    required this.textPrimary,
    required this.textSecondary,
    required this.goldBorder30,
    required this.modalScrim,
    required this.cardShadow,
  });

  final Color brandGold;
  final Color brandBrown;
  final Color brandDark;
  final Color surfaceLight;
  final Color inputFill;

  final Color primary;
  final Color onPrimary;
  final Color primaryContainer;
  final Color onPrimaryContainer;
  final Color inversePrimary;
  final Color primaryFixed;
  final Color primaryFixedDim;
  final Color onPrimaryFixed;
  final Color onPrimaryFixedVariant;

  final Color secondary;
  final Color onSecondary;
  final Color secondaryContainer;
  final Color onSecondaryContainer;
  final Color secondaryFixed;
  final Color secondaryFixedDim;
  final Color onSecondaryFixed;
  final Color onSecondaryFixedVariant;

  final Color tertiary;
  final Color onTertiary;
  final Color tertiaryContainer;
  final Color onTertiaryContainer;
  final Color tertiaryFixed;
  final Color tertiaryFixedDim;
  final Color onTertiaryFixed;
  final Color onTertiaryFixedVariant;

  final Color error;
  final Color onError;
  final Color errorContainer;
  final Color onErrorContainer;

  final Color success;
  final Color warning;

  final Color background;
  final Color onBackground;

  final Color surface;
  final Color surfaceDim;
  final Color surfaceBright;
  final Color surfaceContainerLowest;
  final Color surfaceContainerLow;
  final Color surfaceContainer;
  final Color surfaceContainerHigh;
  final Color surfaceContainerHighest;
  final Color surfaceVariant;
  final Color surfaceTint;

  final Color onSurface;
  final Color onSurfaceVariant;
  final Color inverseSurface;
  final Color inverseOnSurface;

  final Color outline;
  final Color outlineVariant;

  final Color textPrimary;
  final Color textSecondary;

  /// Gold edge border — 30% in dark, 20% in light (Stitch guidelines).
  final Color goldBorder30;

  final Color modalScrim;
  final Color cardShadow;

  static AppColors of(BuildContext context) {
    return Theme.of(context).extension<AppColors>()!;
  }

  /// Dark Imperial Mentorship palette.
  static const dark = AppColors(
    brandGold: Color(0xFFDDB867),
    brandBrown: Color(0xFF4D3922),
    brandDark: Color(0xFF0D0C0D),
    surfaceLight: Color(0xFF1A1A1A),
    inputFill: Color(0xFF1A1A1A),
    primary: Color(0xFFFBD480),
    onPrimary: Color(0xFF3F2E00),
    primaryContainer: Color(0xFFDDB867),
    onPrimaryContainer: Color(0xFF614800),
    inversePrimary: Color(0xFF765A11),
    primaryFixed: Color(0xFFFFDF9D),
    primaryFixedDim: Color(0xFFE7C270),
    onPrimaryFixed: Color(0xFF251A00),
    onPrimaryFixedVariant: Color(0xFF5B4300),
    secondary: Color(0xFFE0C1A2),
    onSecondary: Color(0xFF3F2D17),
    secondaryContainer: Color(0xFF58432B),
    onSecondaryContainer: Color(0xFFCDB092),
    secondaryFixed: Color(0xFFFDDBBD),
    secondaryFixedDim: Color(0xFFE0C1A2),
    onSecondaryFixed: Color(0xFF281805),
    onSecondaryFixedVariant: Color(0xFF58432B),
    tertiary: Color(0xFFDAD8D7),
    onTertiary: Color(0xFF313030),
    tertiaryContainer: Color(0xFFBEBCBC),
    onTertiaryContainer: Color(0xFF4C4C4B),
    tertiaryFixed: Color(0xFFE5E2E1),
    tertiaryFixedDim: Color(0xFFC8C6C5),
    onTertiaryFixed: Color(0xFF1C1B1B),
    onTertiaryFixedVariant: Color(0xFF474746),
    error: Color(0xFFF44336),
    onError: Color(0xFF690005),
    errorContainer: Color(0xFF93000A),
    onErrorContainer: Color(0xFFFFDAD6),
    success: Color(0xFF4CAF50),
    warning: Color(0xFFFF9800),
    background: Color(0xFF141314),
    onBackground: Color(0xFFE6E1E2),
    surface: Color(0xFF141314),
    surfaceDim: Color(0xFF141314),
    surfaceBright: Color(0xFF3A393A),
    surfaceContainerLowest: Color(0xFF0F0E0F),
    surfaceContainerLow: Color(0xFF1C1B1C),
    surfaceContainer: Color(0xFF211F20),
    surfaceContainerHigh: Color(0xFF2B292B),
    surfaceContainerHighest: Color(0xFF363435),
    surfaceVariant: Color(0xFF363435),
    surfaceTint: Color(0xFFE7C270),
    onSurface: Color(0xFFE6E1E2),
    onSurfaceVariant: Color(0xFFD0C5B3),
    inverseSurface: Color(0xFFE6E1E2),
    inverseOnSurface: Color(0xFF323031),
    outline: Color(0xFF998F7F),
    outlineVariant: Color(0xFF4D4638),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFB3B3B3),
    goldBorder30: Color(0x4DDDB867),
    modalScrim: Color(0x99000000),
    cardShadow: Color(0x1ADDB867),
  );

  /// Imperial Light palette (Stitch assets/27db8d1aed5d4bd6800e90e95daaa573).
  static const light = AppColors(
    brandGold: Color(0xFFDDB867),
    brandBrown: Color(0xFF2D2A26),
    brandDark: Color(0xFFFDF8F9),
    surfaceLight: Color(0xFFFFFFFF),
    inputFill: Color(0xFFF4F3F0),
    primary: Color(0xFF765A11),
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: Color(0xFFDDB867),
    onPrimaryContainer: Color(0xFF614800),
    inversePrimary: Color(0xFFE7C270),
    primaryFixed: Color(0xFFFFDF9D),
    primaryFixedDim: Color(0xFFE7C270),
    onPrimaryFixed: Color(0xFF251A00),
    onPrimaryFixedVariant: Color(0xFF5B4300),
    secondary: Color(0xFF625E59),
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: Color(0xFFE5DED8),
    onSecondaryContainer: Color(0xFF66625D),
    secondaryFixed: Color(0xFFE8E1DB),
    secondaryFixedDim: Color(0xFFCCC5BF),
    onSecondaryFixed: Color(0xFF1E1B17),
    onSecondaryFixedVariant: Color(0xFF4A4642),
    tertiary: Color(0xFF645E4B),
    onTertiary: Color(0xFFFFFFFF),
    tertiaryContainer: Color(0xFFC5BCA5),
    onTertiaryContainer: Color(0xFF514C39),
    tertiaryFixed: Color(0xFFECE2C9),
    tertiaryFixedDim: Color(0xFFCFC6AE),
    onTertiaryFixed: Color(0xFF201B0C),
    onTertiaryFixedVariant: Color(0xFF4C4634),
    error: Color(0xFFBA1A1A),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFFDAD6),
    onErrorContainer: Color(0xFF93000A),
    success: Color(0xFF4CAF50),
    warning: Color(0xFFFF9800),
    background: Color(0xFFFDF8F9),
    onBackground: Color(0xFF1C1B1C),
    surface: Color(0xFFFDF8F9),
    surfaceDim: Color(0xFFDDD9DA),
    surfaceBright: Color(0xFFFDF8F9),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFF7F2F3),
    surfaceContainer: Color(0xFFF2EDEE),
    surfaceContainerHigh: Color(0xFFECE7E8),
    surfaceContainerHighest: Color(0xFFE6E1E2),
    surfaceVariant: Color(0xFFE6E1E2),
    surfaceTint: Color(0xFF765A11),
    onSurface: Color(0xFF1C1B1C),
    onSurfaceVariant: Color(0xFF4D4638),
    inverseSurface: Color(0xFF323031),
    inverseOnSurface: Color(0xFFF5EFF0),
    outline: Color(0xFF7F7666),
    outlineVariant: Color(0xFFD0C5B3),
    textPrimary: Color(0xFF0D0C0D),
    textSecondary: Color(0xFF625E59),
    goldBorder30: Color(0x33DDB867),
    modalScrim: Color(0x99000000),
    cardShadow: Color(0x0A0D0C0D),
  );

  @override
  AppColors copyWith({
    Color? brandGold,
    Color? brandBrown,
    Color? brandDark,
    Color? surfaceLight,
    Color? inputFill,
    Color? primary,
    Color? onPrimary,
    Color? primaryContainer,
    Color? onPrimaryContainer,
    Color? inversePrimary,
    Color? primaryFixed,
    Color? primaryFixedDim,
    Color? onPrimaryFixed,
    Color? onPrimaryFixedVariant,
    Color? secondary,
    Color? onSecondary,
    Color? secondaryContainer,
    Color? onSecondaryContainer,
    Color? secondaryFixed,
    Color? secondaryFixedDim,
    Color? onSecondaryFixed,
    Color? onSecondaryFixedVariant,
    Color? tertiary,
    Color? onTertiary,
    Color? tertiaryContainer,
    Color? onTertiaryContainer,
    Color? tertiaryFixed,
    Color? tertiaryFixedDim,
    Color? onTertiaryFixed,
    Color? onTertiaryFixedVariant,
    Color? error,
    Color? onError,
    Color? errorContainer,
    Color? onErrorContainer,
    Color? success,
    Color? warning,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? surfaceDim,
    Color? surfaceBright,
    Color? surfaceContainerLowest,
    Color? surfaceContainerLow,
    Color? surfaceContainer,
    Color? surfaceContainerHigh,
    Color? surfaceContainerHighest,
    Color? surfaceVariant,
    Color? surfaceTint,
    Color? onSurface,
    Color? onSurfaceVariant,
    Color? inverseSurface,
    Color? inverseOnSurface,
    Color? outline,
    Color? outlineVariant,
    Color? textPrimary,
    Color? textSecondary,
    Color? goldBorder30,
    Color? modalScrim,
    Color? cardShadow,
  }) {
    return AppColors(
      brandGold: brandGold ?? this.brandGold,
      brandBrown: brandBrown ?? this.brandBrown,
      brandDark: brandDark ?? this.brandDark,
      surfaceLight: surfaceLight ?? this.surfaceLight,
      inputFill: inputFill ?? this.inputFill,
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      primaryContainer: primaryContainer ?? this.primaryContainer,
      onPrimaryContainer: onPrimaryContainer ?? this.onPrimaryContainer,
      inversePrimary: inversePrimary ?? this.inversePrimary,
      primaryFixed: primaryFixed ?? this.primaryFixed,
      primaryFixedDim: primaryFixedDim ?? this.primaryFixedDim,
      onPrimaryFixed: onPrimaryFixed ?? this.onPrimaryFixed,
      onPrimaryFixedVariant:
          onPrimaryFixedVariant ?? this.onPrimaryFixedVariant,
      secondary: secondary ?? this.secondary,
      onSecondary: onSecondary ?? this.onSecondary,
      secondaryContainer: secondaryContainer ?? this.secondaryContainer,
      onSecondaryContainer: onSecondaryContainer ?? this.onSecondaryContainer,
      secondaryFixed: secondaryFixed ?? this.secondaryFixed,
      secondaryFixedDim: secondaryFixedDim ?? this.secondaryFixedDim,
      onSecondaryFixed: onSecondaryFixed ?? this.onSecondaryFixed,
      onSecondaryFixedVariant:
          onSecondaryFixedVariant ?? this.onSecondaryFixedVariant,
      tertiary: tertiary ?? this.tertiary,
      onTertiary: onTertiary ?? this.onTertiary,
      tertiaryContainer: tertiaryContainer ?? this.tertiaryContainer,
      onTertiaryContainer: onTertiaryContainer ?? this.onTertiaryContainer,
      tertiaryFixed: tertiaryFixed ?? this.tertiaryFixed,
      tertiaryFixedDim: tertiaryFixedDim ?? this.tertiaryFixedDim,
      onTertiaryFixed: onTertiaryFixed ?? this.onTertiaryFixed,
      onTertiaryFixedVariant:
          onTertiaryFixedVariant ?? this.onTertiaryFixedVariant,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      errorContainer: errorContainer ?? this.errorContainer,
      onErrorContainer: onErrorContainer ?? this.onErrorContainer,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      surfaceDim: surfaceDim ?? this.surfaceDim,
      surfaceBright: surfaceBright ?? this.surfaceBright,
      surfaceContainerLowest:
          surfaceContainerLowest ?? this.surfaceContainerLowest,
      surfaceContainerLow: surfaceContainerLow ?? this.surfaceContainerLow,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceContainerHigh: surfaceContainerHigh ?? this.surfaceContainerHigh,
      surfaceContainerHighest:
          surfaceContainerHighest ?? this.surfaceContainerHighest,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      surfaceTint: surfaceTint ?? this.surfaceTint,
      onSurface: onSurface ?? this.onSurface,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      inverseSurface: inverseSurface ?? this.inverseSurface,
      inverseOnSurface: inverseOnSurface ?? this.inverseOnSurface,
      outline: outline ?? this.outline,
      outlineVariant: outlineVariant ?? this.outlineVariant,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      goldBorder30: goldBorder30 ?? this.goldBorder30,
      modalScrim: modalScrim ?? this.modalScrim,
      cardShadow: cardShadow ?? this.cardShadow,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    Color lerpColor(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      brandGold: lerpColor(brandGold, other.brandGold),
      brandBrown: lerpColor(brandBrown, other.brandBrown),
      brandDark: lerpColor(brandDark, other.brandDark),
      surfaceLight: lerpColor(surfaceLight, other.surfaceLight),
      inputFill: lerpColor(inputFill, other.inputFill),
      primary: lerpColor(primary, other.primary),
      onPrimary: lerpColor(onPrimary, other.onPrimary),
      primaryContainer: lerpColor(primaryContainer, other.primaryContainer),
      onPrimaryContainer: lerpColor(onPrimaryContainer, other.onPrimaryContainer),
      inversePrimary: lerpColor(inversePrimary, other.inversePrimary),
      primaryFixed: lerpColor(primaryFixed, other.primaryFixed),
      primaryFixedDim: lerpColor(primaryFixedDim, other.primaryFixedDim),
      onPrimaryFixed: lerpColor(onPrimaryFixed, other.onPrimaryFixed),
      onPrimaryFixedVariant:
          lerpColor(onPrimaryFixedVariant, other.onPrimaryFixedVariant),
      secondary: lerpColor(secondary, other.secondary),
      onSecondary: lerpColor(onSecondary, other.onSecondary),
      secondaryContainer: lerpColor(secondaryContainer, other.secondaryContainer),
      onSecondaryContainer:
          lerpColor(onSecondaryContainer, other.onSecondaryContainer),
      secondaryFixed: lerpColor(secondaryFixed, other.secondaryFixed),
      secondaryFixedDim: lerpColor(secondaryFixedDim, other.secondaryFixedDim),
      onSecondaryFixed: lerpColor(onSecondaryFixed, other.onSecondaryFixed),
      onSecondaryFixedVariant:
          lerpColor(onSecondaryFixedVariant, other.onSecondaryFixedVariant),
      tertiary: lerpColor(tertiary, other.tertiary),
      onTertiary: lerpColor(onTertiary, other.onTertiary),
      tertiaryContainer: lerpColor(tertiaryContainer, other.tertiaryContainer),
      onTertiaryContainer:
          lerpColor(onTertiaryContainer, other.onTertiaryContainer),
      tertiaryFixed: lerpColor(tertiaryFixed, other.tertiaryFixed),
      tertiaryFixedDim: lerpColor(tertiaryFixedDim, other.tertiaryFixedDim),
      onTertiaryFixed: lerpColor(onTertiaryFixed, other.onTertiaryFixed),
      onTertiaryFixedVariant:
          lerpColor(onTertiaryFixedVariant, other.onTertiaryFixedVariant),
      error: lerpColor(error, other.error),
      onError: lerpColor(onError, other.onError),
      errorContainer: lerpColor(errorContainer, other.errorContainer),
      onErrorContainer: lerpColor(onErrorContainer, other.onErrorContainer),
      success: lerpColor(success, other.success),
      warning: lerpColor(warning, other.warning),
      background: lerpColor(background, other.background),
      onBackground: lerpColor(onBackground, other.onBackground),
      surface: lerpColor(surface, other.surface),
      surfaceDim: lerpColor(surfaceDim, other.surfaceDim),
      surfaceBright: lerpColor(surfaceBright, other.surfaceBright),
      surfaceContainerLowest:
          lerpColor(surfaceContainerLowest, other.surfaceContainerLowest),
      surfaceContainerLow:
          lerpColor(surfaceContainerLow, other.surfaceContainerLow),
      surfaceContainer: lerpColor(surfaceContainer, other.surfaceContainer),
      surfaceContainerHigh:
          lerpColor(surfaceContainerHigh, other.surfaceContainerHigh),
      surfaceContainerHighest:
          lerpColor(surfaceContainerHighest, other.surfaceContainerHighest),
      surfaceVariant: lerpColor(surfaceVariant, other.surfaceVariant),
      surfaceTint: lerpColor(surfaceTint, other.surfaceTint),
      onSurface: lerpColor(onSurface, other.onSurface),
      onSurfaceVariant: lerpColor(onSurfaceVariant, other.onSurfaceVariant),
      inverseSurface: lerpColor(inverseSurface, other.inverseSurface),
      inverseOnSurface: lerpColor(inverseOnSurface, other.inverseOnSurface),
      outline: lerpColor(outline, other.outline),
      outlineVariant: lerpColor(outlineVariant, other.outlineVariant),
      textPrimary: lerpColor(textPrimary, other.textPrimary),
      textSecondary: lerpColor(textSecondary, other.textSecondary),
      goldBorder30: lerpColor(goldBorder30, other.goldBorder30),
      modalScrim: lerpColor(modalScrim, other.modalScrim),
      cardShadow: lerpColor(cardShadow, other.cardShadow),
    );
  }
}
