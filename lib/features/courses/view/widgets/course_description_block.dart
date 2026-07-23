import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class CourseDescriptionBlock extends StatefulWidget {
  const CourseDescriptionBlock({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  State<CourseDescriptionBlock> createState() => _CourseDescriptionBlockState();
}

class _CourseDescriptionBlockState extends State<CourseDescriptionBlock> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: textTheme.displayMedium?.copyWith(
            color: colors.textPrimary,
            fontSize: 28,
            height: 1.2,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        AnimatedCrossFade(
          firstChild: Text(
            widget.description,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          secondChild: Text(
            widget.description,
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          crossFadeState:
              _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 200),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _expanded
                    ? 'courses.read_less'.tr()
                    : 'courses.read_more'.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: colors.primary,
                ),
              ),
              Icon(
                _expanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: colors.primary,
                size: 20,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
