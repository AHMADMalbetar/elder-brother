import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';

class CourseProgressSection extends StatelessWidget {
  const CourseProgressSection({super.key, required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final target = progress.clamp(0.0, 1.0).toDouble();

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target),
      duration: AppMotion.duration(context, AppMotion.standard),
      curve: AppMotion.enterCurve,
      builder: (context, value, _) {
        final pct = (value * 100).round();
        return Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'courses.progress_label'.tr(),
                    style: textTheme.titleMedium?.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                Text(
                  'courses.progress_percent'.tr(args: ['$pct']),
                  style: textTheme.titleMedium?.copyWith(color: colors.primary),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 8,
                backgroundColor: colors.surfaceContainerHighest,
                color: colors.primary,
              ),
            ),
          ],
        );
      },
    );
  }
}
