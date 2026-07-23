import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../data/mock_courses.dart';
import 'widgets/course_card.dart';

/// Shared courses list body used by the pushed screen and the bottom tab.
class CoursesListBody extends StatelessWidget {
  const CoursesListBody({
    super.key,
    required this.onExploreCourses,
  });

  final VoidCallback onExploreCourses;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppTheme.screenMargin,
        8,
        AppTheme.screenMargin,
        32,
      ),
      children: [
        Text(
          'courses.heading'.tr(),
          style: textTheme.headlineMedium?.copyWith(
            color: colors.brandGold,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'courses.subtitle'.tr(),
          style: textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 24),
        for (final course in mockCourses) ...[
          CourseCard(course: course),
          const SizedBox(height: 20),
        ],
        const SizedBox(height: 8),
        _ExploreCoursesButton(onTap: onExploreCourses),
      ],
    );
  }
}

class _ExploreCoursesButton extends StatelessWidget {
  const _ExploreCoursesButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        child: CustomPaint(
          painter: _DashedBorderPainter(
            color: colors.goldBorder30,
            radius: AppTheme.radiusCard,
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 18),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add_circle_outline, color: colors.brandGold),
                const SizedBox(width: 12),
                Text(
                  'courses.explore'.tr(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: colors.brandGold,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          Radius.circular(radius),
        ),
      );

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
