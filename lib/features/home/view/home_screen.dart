import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/course_details_screen.dart';
import '../data/mock_home.dart';
import 'subjects_screen.dart';
import 'widgets/academic_year_card.dart';
import 'widgets/featured_course_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _comingSoon(BuildContext context) {
    AppToast.showToast(
      context: context,
      message: 'profile.coming_soon'.tr(),
      type: ToastificationType.info,
    );
  }

  void _openSubjects(BuildContext context, MockAcademicYear year) {
    context.pushRoute(
      '/subjects',
      arguments: SubjectsScreenParam(
        yearId: year.id,
        yearTitleKey: year.titleKey,
      ),
    );
  }

  void _openCourseDetails(BuildContext context, String courseId) {
    context.pushRoute(
      '/course-details',
      arguments: CourseDetailsScreenParam(
        courseId: courseId,
        isSubscribed: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.brandDark,
      appBar: AppBar(
        backgroundColor: colors.background,
        title: Text(
          'home.brand'.tr(),
          style: textTheme.headlineLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          onPressed: () => _comingSoon(context),
          icon: Icon(Icons.menu, color: colors.primary),
        ),
        actions: [
          IconButton(
            onPressed: () => _comingSoon(context),
            icon: Icon(Icons.search, color: colors.onSurfaceVariant),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () => _comingSoon(context),
                icon: Icon(
                  Icons.notifications_outlined,
                  color: colors.onSurfaceVariant,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppTheme.gutter,
          AppTheme.gutter,
          AppTheme.gutter,
          24,
        ),
        children: [
          Text(
            'home.greeting'.tr(args: [MockHome.greetingFirstName]),
            style: textTheme.headlineMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'home.subtitle'.tr(),
            style: textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),
          ...MockHome.years.map(
            (year) => Padding(
              padding: const EdgeInsets.only(bottom: AppTheme.gutter),
              child: AcademicYearCard(
                year: year,
                onTap: () => _openSubjects(context, year),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'home.new_courses'.tr(),
            style: textTheme.titleLarge?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: 16),
          Builder(
            builder: (context) {
              final cardWidth = FeaturedCourseCard.widthForContext(context);
              final textScaler = MediaQuery.textScalerOf(context);
              final cardHeight =
                  FeaturedCourseCard.heightForWidth(cardWidth, textScaler);

              return SizedBox(
                height: cardHeight,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: MockHome.featuredCourses.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final course = MockHome.featuredCourses[index];
                    return FeaturedCourseCard(
                      course: course,
                      width: cardWidth,
                      onTap: () => _openCourseDetails(context, course.id),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
