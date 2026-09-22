import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/courses_screen.dart';
import '../data/models/subject_model.dart';
import 'manager/bloc/home_bloc.dart';
import 'widgets/subject_list_tile.dart';

class SubjectsScreenParam {
  const SubjectsScreenParam({required this.yearId, required this.yearTitle});

  final String yearId;
  final String yearTitle;
}

@AutoRoutePage(path: '/subjects')
class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key, this.param});

  final SubjectsScreenParam? param;

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen> {
  final _searchController = TextEditingController();
  late final HomeBloc _homeBloc;
  late final int _yearId;

  @override
  void initState() {
    super.initState();
    _yearId = int.tryParse(widget.param?.yearId ?? '') ?? 0;
    _homeBloc = getIt<HomeBloc>()
      ..add(LoadSubjectsEvent(academicYearId: _yearId));
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    _homeBloc.close();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim();
    _homeBloc.add(LoadSubjectsEvent(academicYearId: _yearId, q: query));
  }

  void _openCourses(SubjectModel subject) {
    context.pushRoute(
      '/courses',
      arguments: CoursesScreenParam(
        subjectId: subject.idString,
        subjectTitle: subject.title,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final title = widget.param?.yearTitle ?? '';
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider.value(
      value: _homeBloc,
      child: BlocConsumer<HomeBloc, HomeState>(
        listenWhen: (p, c) =>
            p.subjectsStatus != c.subjectsStatus &&
            c.subjectsStatus == BlocStatus.failed,
        listener: (context, state) {
          AppToast.showToast(
            context: context,
            message: state.errorMessage ?? 'profile.load_failed'.tr(),
            type: ToastificationType.error,
          );
        },
        builder: (context, state) {
          final subjects = state.subjects;

          return Scaffold(
            backgroundColor: colors.brandDark,
            appBar: AppBar(
              backgroundColor: colors.background,
              title: Text(
                title,
                style: textTheme.headlineLarge?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            body: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppTheme.screenMargin,
                    8,
                    AppTheme.screenMargin,
                    8,
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'home.subjects_search_hint'.tr(),
                      prefixIcon: const Icon(Icons.search),
                    ),
                  ),
                ),
                Expanded(
                  child: AppMotionSwitcher(
                    child:
                        state.subjectsStatus == BlocStatus.loading &&
                            subjects.isEmpty
                        ? const Center(
                            key: ValueKey('subjects-loading'),
                            child: CircularProgressIndicator(),
                          )
                        : RefreshIndicator(
                            key: const ValueKey('subjects-content'),
                            onRefresh: () async {
                              _homeBloc.add(
                                LoadSubjectsEvent(academicYearId: _yearId),
                              );
                              await Future<void>.delayed(
                                const Duration(milliseconds: 300),
                              );
                            },
                            child: ListView.separated(
                              padding: const EdgeInsets.fromLTRB(
                                AppTheme.screenMargin,
                                8,
                                AppTheme.screenMargin,
                                32,
                              ),
                              itemCount: subjects.length,
                              separatorBuilder: (_, index) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                final subject = subjects[index];
                                return SubjectListTile(
                                  key: ValueKey(subject.idString),
                                  subject: subject,
                                  onTap: () => _openCourses(subject),
                                );
                              },
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
