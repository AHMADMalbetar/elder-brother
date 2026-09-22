import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../courses/data/models/course_summary_model.dart';

class FeaturedCourseCard extends StatelessWidget {
  const FeaturedCourseCard({
    super.key,
    required this.course,
    required this.onTap,
    required this.width,
  });

  final CourseSummaryModel course;
  final VoidCallback onTap;
  final double width;

  static const double imageAspectRatio = 16 / 9;
  static const double _baseTextBlockHeight = 72;

  static double widthForContext(BuildContext context) {
    final contentWidth =
        MediaQuery.sizeOf(context).width - (AppTheme.gutter * 2);
    return (contentWidth * 0.72).clamp(220.0, 300.0);
  }

  static double textBlockHeight(TextScaler textScaler) {
    return textScaler.scale(_baseTextBlockHeight).clamp(64.0, 96.0);
  }

  static double heightForWidth(double width, TextScaler textScaler) {
    return (width / imageAspectRatio) + textBlockHeight(textScaler);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final textScaler = MediaQuery.textScalerOf(context);
    final detailsHeight = textBlockHeight(textScaler);
    final imageUrl = course.thumbnailUrl;

    return SizedBox(
      width: width,
      height: heightForWidth(width, textScaler),
      child: AppPressable(
        child: Material(
          color: colors.surfaceLight,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                border: Border.all(color: colors.goldBorder30),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (imageUrl != null && imageUrl.isNotEmpty)
                          Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                ColoredBox(
                                  color: colors.surfaceContainer,
                                  child: Icon(
                                    Icons.play_circle_outline,
                                    color: colors.brandGold,
                                    size: 40,
                                  ),
                                ),
                          )
                        else
                          ColoredBox(
                            color: colors.surfaceContainer,
                            child: Icon(
                              Icons.play_circle_outline,
                              color: colors.brandGold,
                              size: 40,
                            ),
                          ),
                        if (course.isFeatured)
                          PositionedDirectional(
                            top: 8,
                            end: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: colors.primary,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                'home.new_badge'.tr(),
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.onPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: detailsHeight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.cardPadding,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            course.shortDescription ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelLarge?.copyWith(
                              color: colors.primary,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Expanded(
                            child: Text(
                              course.title ?? '',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleMedium?.copyWith(
                                color: colors.textPrimary,
                                fontSize: 15,
                                height: 1.25,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
