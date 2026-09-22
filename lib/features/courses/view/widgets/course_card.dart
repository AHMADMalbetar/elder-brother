import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/course_summary_model.dart';
import '../course_details_screen.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});

  final CourseSummaryModel course;

  void _openDetails(BuildContext context) {
    context.pushRoute(
      '/course-details',
      arguments: CourseDetailsScreenParam(
        courseId: course.idString,
        isSubscribed: course.isActive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isActive = course.isActive;
    final statusBg = isActive
        ? colors.success.withValues(alpha: 0.10)
        : colors.error.withValues(alpha: 0.10);
    final statusFg = isActive ? colors.success : colors.error;
    final statusBorder = isActive
        ? colors.success.withValues(alpha: 0.30)
        : colors.error.withValues(alpha: 0.30);
    final statusLabel = isActive
        ? 'courses.status_active'.tr()
        : 'courses.status_expired'.tr();
    final watchedHours = _formatWatchedHours(course.watchedHours);
    final startsAt = _formatCourseCardDate(course.startsAt);
    final expiresAt = _formatCourseCardDate(course.expiresAt);

    final card = AppPressable(
      child: Material(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        child: InkWell(
          onTap: () => _openDetails(context),
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          child: Container(
            padding: const EdgeInsets.all(AppTheme.cardPadding),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              border: Border.all(color: colors.goldBorder30),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CourseThumbnail(
                  url: course.thumbnailUrl,
                  grayscale: !isActive,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        course.title ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: statusBg,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: statusBorder),
                        ),
                        child: Text(
                          statusLabel,
                          style: textTheme.labelLarge?.copyWith(
                            color: statusFg,
                            fontWeight: FontWeight.w700,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      if (startsAt != null) ...[
                        const SizedBox(height: 8),
                        _CourseMetaRow(
                          icon: Icons.calendar_today_outlined,
                          text: 'courses.subscribed_on'.tr(args: [startsAt]),
                        ),
                      ],
                      if (watchedHours != null) ...[
                        const SizedBox(height: 4),
                        _CourseMetaRow(
                          icon: Icons.schedule_outlined,
                          text: 'courses.watched_hours'.tr(
                            args: [watchedHours],
                          ),
                        ),
                      ],
                      if (expiresAt != null) ...[
                        const SizedBox(height: 4),
                        _CourseMetaRow(
                          icon: Icons.event_busy_outlined,
                          text: 'courses.expires_on'.tr(args: [expiresAt]),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (isActive) return card;
    return Opacity(opacity: 0.6, child: card);
  }
}

String? _formatCourseCardDate(String? value) {
  final raw = value?.trim();
  if (raw == null || raw.isEmpty) return null;

  final parsed = DateTime.tryParse(raw);
  if (parsed == null) return raw;

  final local = parsed.toLocal();
  final hour = local.hour % 12 == 0 ? 12 : local.hour % 12;
  final period = local.hour < 12 ? 'AM' : 'PM';

  return '${_twoDigits(local.year)}-'
      '${_twoDigits(local.month)}-'
      '${_twoDigits(local.day)} '
      '${_twoDigits(hour)}:'
      '${_twoDigits(local.minute)} '
      '$period';
}

String _twoDigits(int value) => value.toString().padLeft(2, '0');

String? _formatWatchedHours(num? value) {
  if (value == null) return null;
  return value.toDouble().toStringAsFixed(1);
}

class _CourseThumbnail extends StatelessWidget {
  const _CourseThumbnail({required this.url, required this.grayscale});

  final String? url;
  final bool grayscale;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    Widget image = url != null && url!.isNotEmpty
        ? Image.network(
            url!,
            width: 96,
            height: 96,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              width: 96,
              height: 96,
              color: colors.surfaceContainer,
              child: Icon(Icons.menu_book_outlined, color: colors.brandGold),
            ),
          )
        : Container(
            width: 96,
            height: 96,
            color: colors.surfaceContainer,
            child: Icon(Icons.menu_book_outlined, color: colors.brandGold),
          );

    if (grayscale) {
      image = ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0.2126,
          0.7152,
          0.0722,
          0,
          0,
          0,
          0,
          0,
          1,
          0,
        ]),
        child: image,
      );
    }

    return Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.radiusInput),
        border: Border.all(color: colors.goldBorder30),
      ),
      clipBehavior: Clip.antiAlias,
      child: image,
    );
  }
}

class _CourseMetaRow extends StatelessWidget {
  const _CourseMetaRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Row(
      children: [
        Icon(icon, size: 14, color: colors.onSurfaceVariant),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colors.onSurfaceVariant,
              fontSize: 11,
            ),
          ),
        ),
      ],
    );
  }
}
