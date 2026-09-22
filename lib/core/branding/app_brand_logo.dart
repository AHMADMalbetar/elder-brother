import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../theme/app_theme_preset.dart';
import '../theme/theme_cubit.dart';

/// The in-app mark follows the active visual system independently of the
/// launcher icon selected by the user.
class AppBrandLogo extends StatelessWidget {
  const AppBrandLogo({
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  final double? width;
  final double? height;
  final BoxFit fit;

  static String assetFor(AppThemePreset preset) => switch (preset) {
    AppThemePreset.focus => 'assets/branding/app_logos/focus.png',
    AppThemePreset.day => 'assets/branding/app_logos/day.png',
    AppThemePreset.night => 'assets/branding/app_logos/night.png',
    // No separate violet mark was supplied; the light day mark has the same
    // contrast profile and remains legible on the violet light surface.
    AppThemePreset.violet => 'assets/branding/app_logos/day.png',
  };

  @override
  Widget build(BuildContext context) {
    final preset = context.watch<ThemeCubit>().state;
    return ExcludeSemantics(
      child: Image.asset(
        assetFor(preset),
        width: width,
        height: height,
        fit: fit,
        filterQuality: FilterQuality.high,
      ),
    );
  }
}
