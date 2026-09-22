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

  // Semantic aliases used by the three-palette design system. The legacy
  // fields remain temporarily so existing feature widgets stay source
  // compatible while the token migration is completed incrementally.
  Color get brandAccent => brandGold;
  Color get appBackground => brandDark;
  Color get surfaceRaised => surfaceLight;
  Color get accentBorder => goldBorder30;

  static AppColors of(BuildContext context) {
    return Theme.of(context).extension<AppColors>()!;
  }

  /// The four product palettes. The legacy [dark]/[light] getters below are
  /// retained as compatibility aliases for feature code still being migrated.
  static final AppColors focus = _createPalette(
    background: const Color(0xFF1B1A17),
    primary: const Color(0xFFF0A500),
    onPrimary: const Color(0xFF1B1A17),
    secondary: const Color(0xFFE6D5B8),
    onSecondary: const Color(0xFF1B1A17),
    text: const Color(0xFFE6D5B8),
    brightness: Brightness.dark,
  );

  static final AppColors day = _createPalette(
    background: const Color(0xFFF1F5F9),
    primary: const Color(0xFF16325B),
    onPrimary: const Color(0xFFF1F5F9),
    secondary: const Color(0xFF227B94),
    onSecondary: Colors.white,
    text: const Color(0xFF16325B),
    brightness: Brightness.light,
  );

  static final AppColors night = _createPalette(
    background: const Color(0xFF1E293B),
    primary: const Color(0xFFA2D2C8),
    onPrimary: const Color(0xFF1E293B),
    secondary: const Color(0xFFF1F5F9),
    onSecondary: const Color(0xFF1E293B),
    text: const Color(0xFFF1F5F9),
    brightness: Brightness.dark,
  );

  static final AppColors violet = _createPalette(
    background: const Color(0xFFF6F4F9),
    primary: const Color(0xFF2D233C),
    onPrimary: const Color(0xFFF6F4F9),
    secondary: const Color(0xFF705C82),
    onSecondary: Colors.white,
    text: const Color(0xFF2D233C),
    brightness: Brightness.light,
  );

  static AppColors get dark => focus;
  static AppColors get light => day;

  static AppColors _createPalette({
    required Color background,
    required Color primary,
    required Color onPrimary,
    required Color secondary,
    required Color onSecondary,
    required Color text,
    required Brightness brightness,
  }) {
    final seed = ColorScheme.fromSeed(
      seedColor: primary,
      brightness: brightness,
    );
    Color blend(Color overlay, double alpha) =>
        Color.alphaBlend(overlay.withValues(alpha: alpha), background);
    final isDark = brightness == Brightness.dark;
    final raised = isDark ? blend(Colors.white, 0.06) : blend(primary, 0.04);
    final low = isDark ? blend(Colors.white, 0.04) : blend(primary, 0.02);
    final container = isDark ? blend(Colors.white, 0.10) : blend(primary, 0.06);
    final high = isDark ? blend(Colors.white, 0.14) : blend(primary, 0.10);
    final highest = isDark ? blend(Colors.white, 0.18) : blend(primary, 0.14);
    final outline = isDark ? blend(text, 0.52) : blend(primary, 0.42);
    return AppColors(
      brandGold: primary,
      brandBrown: outline,
      brandDark: background,
      surfaceLight: raised,
      inputFill: low,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primary,
      onPrimaryContainer: onPrimary,
      inversePrimary: seed.inversePrimary,
      primaryFixed: seed.primaryFixed,
      primaryFixedDim: seed.primaryFixedDim,
      onPrimaryFixed: seed.onPrimaryFixed,
      onPrimaryFixedVariant: seed.onPrimaryFixedVariant,
      secondary: secondary,
      onSecondary: onSecondary,
      secondaryContainer: blend(secondary, 0.18),
      onSecondaryContainer: text,
      secondaryFixed: seed.secondaryFixed,
      secondaryFixedDim: seed.secondaryFixedDim,
      onSecondaryFixed: seed.onSecondaryFixed,
      onSecondaryFixedVariant: seed.onSecondaryFixedVariant,
      tertiary: secondary,
      onTertiary: onSecondary,
      tertiaryContainer: blend(secondary, 0.24),
      onTertiaryContainer: text,
      tertiaryFixed: seed.tertiaryFixed,
      tertiaryFixedDim: seed.tertiaryFixedDim,
      onTertiaryFixed: seed.onTertiaryFixed,
      onTertiaryFixedVariant: seed.onTertiaryFixedVariant,
      error: seed.error,
      onError: seed.onError,
      errorContainer: seed.errorContainer,
      onErrorContainer: seed.onErrorContainer,
      success: const Color(0xFF4CAF50),
      warning: const Color(0xFFFF9800),
      background: background,
      onBackground: text,
      surface: background,
      surfaceDim: isDark ? blend(Colors.black, 0.10) : blend(primary, 0.08),
      surfaceBright: isDark ? blend(Colors.white, 0.20) : background,
      surfaceContainerLowest: isDark ? blend(Colors.black, 0.08) : background,
      surfaceContainerLow: low,
      surfaceContainer: container,
      surfaceContainerHigh: high,
      surfaceContainerHighest: highest,
      surfaceVariant: highest,
      surfaceTint: primary,
      onSurface: text,
      onSurfaceVariant: text,
      inverseSurface: text,
      inverseOnSurface: background,
      outline: outline,
      outlineVariant: isDark ? blend(text, 0.26) : blend(primary, 0.22),
      textPrimary: text,
      textSecondary: text.withValues(alpha: 0.72),
      goldBorder30: primary.withValues(alpha: isDark ? 0.30 : 0.24),
      modalScrim: Colors.black.withValues(alpha: 0.60),
      cardShadow: Colors.black.withValues(alpha: isDark ? 0.24 : 0.10),
    );
  }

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
      onPrimaryContainer: lerpColor(
        onPrimaryContainer,
        other.onPrimaryContainer,
      ),
      inversePrimary: lerpColor(inversePrimary, other.inversePrimary),
      primaryFixed: lerpColor(primaryFixed, other.primaryFixed),
      primaryFixedDim: lerpColor(primaryFixedDim, other.primaryFixedDim),
      onPrimaryFixed: lerpColor(onPrimaryFixed, other.onPrimaryFixed),
      onPrimaryFixedVariant: lerpColor(
        onPrimaryFixedVariant,
        other.onPrimaryFixedVariant,
      ),
      secondary: lerpColor(secondary, other.secondary),
      onSecondary: lerpColor(onSecondary, other.onSecondary),
      secondaryContainer: lerpColor(
        secondaryContainer,
        other.secondaryContainer,
      ),
      onSecondaryContainer: lerpColor(
        onSecondaryContainer,
        other.onSecondaryContainer,
      ),
      secondaryFixed: lerpColor(secondaryFixed, other.secondaryFixed),
      secondaryFixedDim: lerpColor(secondaryFixedDim, other.secondaryFixedDim),
      onSecondaryFixed: lerpColor(onSecondaryFixed, other.onSecondaryFixed),
      onSecondaryFixedVariant: lerpColor(
        onSecondaryFixedVariant,
        other.onSecondaryFixedVariant,
      ),
      tertiary: lerpColor(tertiary, other.tertiary),
      onTertiary: lerpColor(onTertiary, other.onTertiary),
      tertiaryContainer: lerpColor(tertiaryContainer, other.tertiaryContainer),
      onTertiaryContainer: lerpColor(
        onTertiaryContainer,
        other.onTertiaryContainer,
      ),
      tertiaryFixed: lerpColor(tertiaryFixed, other.tertiaryFixed),
      tertiaryFixedDim: lerpColor(tertiaryFixedDim, other.tertiaryFixedDim),
      onTertiaryFixed: lerpColor(onTertiaryFixed, other.onTertiaryFixed),
      onTertiaryFixedVariant: lerpColor(
        onTertiaryFixedVariant,
        other.onTertiaryFixedVariant,
      ),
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
      surfaceContainerLowest: lerpColor(
        surfaceContainerLowest,
        other.surfaceContainerLowest,
      ),
      surfaceContainerLow: lerpColor(
        surfaceContainerLow,
        other.surfaceContainerLow,
      ),
      surfaceContainer: lerpColor(surfaceContainer, other.surfaceContainer),
      surfaceContainerHigh: lerpColor(
        surfaceContainerHigh,
        other.surfaceContainerHigh,
      ),
      surfaceContainerHighest: lerpColor(
        surfaceContainerHighest,
        other.surfaceContainerHighest,
      ),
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
