import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/mock_courses.dart';
import '../course_details_screen.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});

  final MockCourse course;

  void _openDetails(BuildContext context) {
    final isActive = course.status == CourseStatus.active;
    context.pushRoute(
      '/course-details',
      arguments: CourseDetailsScreenParam(
        courseId: course.id,
        isSubscribed: isActive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isActive = course.status == CourseStatus.active;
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

    final card = Material(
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
                asset: course.thumbnailAsset,
                grayscale: !isActive,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      course.title,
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
                    const SizedBox(height: 8),
                    _DateRow(
                      icon: Icons.calendar_today_outlined,
                      text: 'courses.subscribed_on'
                          .tr(args: [course.subscribedOn]),
                    ),
                    const SizedBox(height: 4),
                    _DateRow(
                      icon: Icons.event_busy_outlined,
                      text:
                          'courses.expires_on'.tr(args: [course.expiresOn]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (isActive) return card;
    return Opacity(opacity: 0.6, child: card);
  }
}

class _CourseThumbnail extends StatelessWidget {
  const _CourseThumbnail({
    required this.asset,
    required this.grayscale,
  });

  final String asset;
  final bool grayscale;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    Widget image = Image.asset(
      asset,
      width: 96,
      height: 96,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: 96,
        height: 96,
        color: colors.surfaceContainer,
        child: Icon(
          Icons.menu_book_outlined,
          color: colors.brandGold,
        ),
      ),
    );

    if (grayscale) {
      image = ColorFiltered(
        colorFilter: const ColorFilter.matrix(<double>[
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0.2126, 0.7152, 0.0722, 0, 0,
          0, 0, 0, 1, 0,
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

class _DateRow extends StatelessWidget {
  const _DateRow({required this.icon, required this.text});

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
