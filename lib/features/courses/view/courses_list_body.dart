import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import 'manager/bloc/courses_bloc.dart';
import 'widgets/course_card.dart';

/// Shared courses list body used by the pushed screen and the bottom tab.
class CoursesListBody extends StatelessWidget {
  const CoursesListBody({
    super.key,
    required this.onExploreCourses,
    this.useSubjectCourses = false,
  });

  final VoidCallback onExploreCourses;
  final bool useSubjectCourses;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<CoursesBloc, CoursesState>(
      builder: (context, state) {
        final courses = useSubjectCourses
            ? state.subjectCourses
            : state.myCourses;
        final status = useSubjectCourses
            ? state.subjectCoursesStatus
            : state.myCoursesStatus;
        final loading = status == BlocStatus.loading && courses.isEmpty;

        return AppMotionSwitcher(
          child: loading
              ? const Center(
                  key: ValueKey('courses-loading'),
                  child: CircularProgressIndicator(),
                )
              : RefreshIndicator(
                  key: const ValueKey('courses-content'),
                  onRefresh: () async {
                    final bloc = context.read<CoursesBloc>();
                    if (useSubjectCourses) {
                      // Parent already loaded with subject id; re-dispatch my courses
                      // is wrong — subject screen owns subjectId. Trigger via parent.
                    } else {
                      bloc.add(LoadMyCourses());
                    }
                    await Future<void>.delayed(
                      const Duration(milliseconds: 300),
                    );
                  },
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AppTheme.screenMargin,
                      8,
                      AppTheme.screenMargin,
                      32,
                    ),
                    children: [
                      Text(
                        'courses.heading'.tr(),
                        style: textTheme.headlineMedium?.copyWith(
                          color: colors.brandGold,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'courses.subtitle'.tr(),
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (courses.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Text(
                            'courses.empty'.tr(),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        for (var i = 0; i < courses.length; i++) ...[
                          CourseCard(
                            key: ValueKey(courses[i].idString),
                            course: courses[i],
                          ),
                          const SizedBox(height: 20),
                        ],
                      const SizedBox(height: 8),
                      _ExploreCoursesButton(onTap: onExploreCourses),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _ExploreCoursesButton extends StatelessWidget {
  const _ExploreCoursesButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AppPressable(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          child: CustomPaint(
            painter: _DashedBorderPainter(
              color: colors.goldBorder30,
              radius: AppTheme.radiusCard,
            ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline, color: colors.brandGold),
                  const SizedBox(width: 12),
                  Text(
                    'courses.explore'.tr(),
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: colors.brandGold),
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

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );

    const dashWidth = 6.0;
    const dashSpace = 4.0;
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = distance + dashWidth;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance = next + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.radius != radius;
  }
}
