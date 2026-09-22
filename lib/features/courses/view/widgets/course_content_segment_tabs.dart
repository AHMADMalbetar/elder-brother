import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';

class CourseContentSegmentTabs extends StatelessWidget {
  const CourseContentSegmentTabs({
    super.key,
    required this.controller,
    required this.videosLabel,
    required this.filesLabel,
  });

  final TabController controller;
  final String videosLabel;
  final String filesLabel;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final colors = AppColors.of(context);

        return DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: colors.surfaceContainerHighest),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: _SegmentTab(
                  label: videosLabel,
                  selected: controller.index == 0,
                  onTap: () => controller.animateTo(
                    0,
                    duration: AppMotion.duration(context, AppMotion.standard),
                    curve: AppMotion.enterCurve,
                  ),
                ),
              ),
              Expanded(
                child: _SegmentTab(
                  label: filesLabel,
                  selected: controller.index == 1,
                  onTap: () => controller.animateTo(
                    1,
                    duration: AppMotion.duration(context, AppMotion.standard),
                    curve: AppMotion.enterCurve,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SegmentTab extends StatelessWidget {
  const _SegmentTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final duration = AppMotion.duration(context, AppMotion.standard);

    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AnimatedDefaultTextStyle(
              duration: duration,
              curve: AppMotion.enterCurve,
              style:
                  Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: selected ? colors.primary : colors.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ) ??
                  const TextStyle(),
              child: Text(label, textAlign: TextAlign.center),
            ),
          ),
          AnimatedContainer(
            duration: duration,
            curve: AppMotion.exitCurve,
            height: 2,
            width: double.infinity,
            color: selected ? colors.primary : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
