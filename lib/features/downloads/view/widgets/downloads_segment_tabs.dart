import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class DownloadsSegmentTabs extends StatelessWidget {
  const DownloadsSegmentTabs({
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
              bottom: BorderSide(color: colors.outlineVariant),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: _SegmentTab(
                  label: videosLabel,
                  selected: controller.index == 0,
                  onTap: () => controller.animateTo(0),
                ),
              ),
              Expanded(
                child: _SegmentTab(
                  label: filesLabel,
                  selected: controller.index == 1,
                  onTap: () => controller.animateTo(1),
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

    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: selected ? colors.primary : colors.outline,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            height: 4,
            width: double.infinity,
            decoration: BoxDecoration(
              color: selected ? colors.primary : Colors.transparent,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
