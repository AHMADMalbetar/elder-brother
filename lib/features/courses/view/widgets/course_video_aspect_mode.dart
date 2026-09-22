import 'package:flutter/material.dart';

/// Aspect presets exposed by the course video player.
enum CourseVideoAspectMode { original, square, portrait, landscape, fullScreen }

extension CourseVideoAspectModePresentation on CourseVideoAspectMode {
  String get labelKey => switch (this) {
    CourseVideoAspectMode.original => 'courses.player_aspect_original',
    CourseVideoAspectMode.square => 'courses.player_aspect_square',
    CourseVideoAspectMode.portrait => 'courses.player_aspect_portrait',
    CourseVideoAspectMode.landscape => 'courses.player_aspect_landscape',
    CourseVideoAspectMode.fullScreen => 'courses.player_aspect_full_screen',
  };

  double? get fixedAspectRatio => switch (this) {
    CourseVideoAspectMode.original || CourseVideoAspectMode.fullScreen => null,
    CourseVideoAspectMode.square => 1,
    CourseVideoAspectMode.portrait => 3 / 4,
    CourseVideoAspectMode.landscape => 16 / 9,
  };

  BoxFit get fit => switch (this) {
    CourseVideoAspectMode.original => BoxFit.contain,
    CourseVideoAspectMode.square ||
    CourseVideoAspectMode.portrait ||
    CourseVideoAspectMode.landscape => BoxFit.fill,
    CourseVideoAspectMode.fullScreen => BoxFit.cover,
  };
}

double aspectRatioForCourseVideoMode({
  required CourseVideoAspectMode mode,
  required double sourceAspectRatio,
  required Size viewport,
}) {
  final fixedRatio = mode.fixedAspectRatio;
  if (fixedRatio != null) return fixedRatio;
  if (mode == CourseVideoAspectMode.fullScreen && viewport.height > 0) {
    return viewport.width / viewport.height;
  }
  return sourceAspectRatio > 0 ? sourceAspectRatio : 16 / 9;
}
