import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/data/models/course_summary_model.dart';
import '../../courses/view/course_details_screen.dart';
import '../../courses/view/courses_screen.dart';
import '../data/models/home_model.dart';
import 'manager/bloc/home_bloc.dart';
import 'subjects_screen.dart';
import 'widgets/academic_year_card.dart';
import 'widgets/featured_course_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeBloc _homeBloc;

  @override
  void initState() {
    super.initState();
    _homeBloc = getIt<HomeBloc>()..add(LoadHomeEvent());
  }

  @override
  void dispose() {
    _homeBloc.close();
    super.dispose();
  }

  void _openSubjects(BuildContext context, AcademicYearModel year) {
    context.pushRoute(
      '/subjects',
      arguments: SubjectsScreenParam(
        yearId: year.idString,
        yearTitle: year.title ?? '',
      ),
    );
  }

  void _openCourseDetails(BuildContext context, CourseSummaryModel course) {
    context.pushRoute(
      '/course-details',
      arguments: CourseDetailsScreenParam(
        courseId: course.idString,
        isSubscribed: course.isActive,
      ),
    );
  }

  Future<void> _openSearch(BuildContext context) async {
    final q = await showDialog<String>(
      context: context,
      builder: (ctx) {
        final controller = TextEditingController();
        return AlertDialog(
          title: Text('home.search'.tr()),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: InputDecoration(hintText: 'home.search_hint'.tr()),
            onSubmitted: (v) => Navigator.of(ctx).pop(v.trim()),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: Text('qr_scanner.preview_cancel'.tr()),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(controller.text.trim()),
              child: Text('home.search'.tr()),
            ),
          ],
        );
      },
    );
    if (q == null || q.isEmpty || !context.mounted) return;
    context.pushRoute(
      '/courses',
      arguments: CoursesScreenParam(searchQuery: q),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider.value(
      value: _homeBloc,
      child: BlocConsumer<HomeBloc, HomeState>(
        listenWhen: (p, c) =>
            p.homeStatus != c.homeStatus && c.homeStatus == BlocStatus.failed,
        listener: (context, state) {
          AppToast.showToast(
            context: context,
            message: state.errorMessage ?? 'profile.load_failed'.tr(),
            type: ToastificationType.error,
          );
        },
        builder: (context, state) {
          final home = state.home;
          final showBadge = state.unreadCount > 0;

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
              actions: [
                IconButton(
                  onPressed: () => _openSearch(context),
                  icon: Icon(Icons.search, color: colors.onSurfaceVariant),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    IconButton(
                      onPressed: () => context.pushRoute('/notifications'),
                      icon: Icon(
                        Icons.notifications_outlined,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (showBadge)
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
            body: AppMotionSwitcher(
              child: state.homeStatus == BlocStatus.loading && home == null
                  ? const Center(
                      key: ValueKey('home-loading'),
                      child: CircularProgressIndicator(),
                    )
                  : RefreshIndicator(
                      key: const ValueKey('home-content'),
                      onRefresh: () async {
                        _homeBloc.add(LoadHomeEvent());
                        await Future<void>.delayed(
                          const Duration(milliseconds: 400),
                        );
                      },
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          AppTheme.gutter,
                          AppTheme.gutter,
                          AppTheme.gutter,
                          24,
                        ),
                        children: [
                          AppEntrance(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'home.greeting'.tr(
                                    args: [home?.firstName ?? ''],
                                  ),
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
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          AppEntrance(
                            delay: const Duration(milliseconds: 40),
                            child: Column(
                              children: [
                                ...(home?.academicYears ?? const []).map(
                                  (year) => Padding(
                                    padding: const EdgeInsets.only(
                                      bottom: AppTheme.gutter,
                                    ),
                                    child: AcademicYearCard(
                                      year: year,
                                      onTap: () => _openSubjects(context, year),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          AppEntrance(
                            delay: const Duration(milliseconds: 80),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'home.new_courses'.tr(),
                                  style: textTheme.titleLarge?.copyWith(
                                    color: colors.primary,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Builder(
                                  builder: (context) {
                                    final featured =
                                        home?.featuredCourses ?? const [];
                                    final cardWidth =
                                        FeaturedCourseCard.widthForContext(
                                          context,
                                        );
                                    final textScaler = MediaQuery.textScalerOf(
                                      context,
                                    );
                                    final cardHeight =
                                        FeaturedCourseCard.heightForWidth(
                                          cardWidth,
                                          textScaler,
                                        );

                                    if (featured.isEmpty) {
                                      return Text(
                                        'home.no_featured'.tr(),
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      );
                                    }

                                    return SizedBox(
                                      height: cardHeight,
                                      child: ListView.separated(
                                        scrollDirection: Axis.horizontal,
                                        itemCount: featured.length,
                                        separatorBuilder: (context, index) =>
                                            const SizedBox(width: 16),
                                        itemBuilder: (context, index) {
                                          final course = featured[index];
                                          return FeaturedCourseCard(
                                            course: course,
                                            width: cardWidth,
                                            onTap: () => _openCourseDetails(
                                              context,
                                              course,
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
