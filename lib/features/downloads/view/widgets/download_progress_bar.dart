import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';

class DownloadProgressBar extends StatelessWidget {
  const DownloadProgressBar({
    super.key,
    required this.progress,
    this.active = true,
  });

  final double progress;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final clamped = progress.clamp(0.0, 1.0);
    final fill = active ? colors.primary : colors.outlineVariant;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: clamped),
      duration: AppMotion.duration(context, AppMotion.standard),
      curve: AppMotion.enterCurve,
      builder: (context, value, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 8,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(color: colors.surfaceContainerHighest),
                FractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
                  widthFactor: value,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: active
                          ? [
                              BoxShadow(
                                color: colors.primary.withValues(alpha: 0.3),
                                blurRadius: 10,
                              ),
                            ]
                          : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
