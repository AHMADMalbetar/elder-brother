import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class ProfileStatsCard extends StatelessWidget {
  const ProfileStatsCard({
    super.key,
    required this.coursesCount,
    required this.hoursCount,
  });

  final int coursesCount;
  final int hoursCount;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surfaceLight,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(color: colors.goldBorder30),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _StatColumn(
                value: coursesCount,
                label: 'profile.courses'.tr(),
                textTheme: textTheme,
              ),
            ),
            VerticalDivider(width: 1, thickness: 1, color: colors.goldBorder30),
            Expanded(
              child: _StatColumn(
                value: hoursCount,
                label: 'profile.hours'.tr(),
                textTheme: textTheme,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.value,
    required this.label,
    required this.textTheme,
  });

  final int value;
  final String label;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      children: [
        TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: 0, end: value.toDouble()),
          duration: AppMotion.duration(context, AppMotion.standard),
          curve: AppMotion.enterCurve,
          builder: (context, animatedValue, _) => Text(
            '${animatedValue.round()}',
            style: textTheme.headlineMedium?.copyWith(
              color: colors.brandGold,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(color: colors.textSecondary),
        ),
      ],
    );
  }
}
