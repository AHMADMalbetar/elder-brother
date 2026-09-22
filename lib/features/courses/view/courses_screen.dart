import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../main/navigation/main_tab_navigation.dart';
import 'courses_list_body.dart';
import 'manager/bloc/courses_bloc.dart';

class CoursesScreenParam {
  const CoursesScreenParam({
    this.subjectId,
    this.subjectTitle,
    this.searchQuery,
  });

  final String? subjectId;
  final String? subjectTitle;
  final String? searchQuery;
}

@AutoRoutePage(path: '/courses')
class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key, this.param});

  final CoursesScreenParam? param;

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  late final CoursesBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<CoursesBloc>();
    final subjectId = int.tryParse(widget.param?.subjectId ?? '');
    final searchQuery = widget.param?.searchQuery;
    if (searchQuery != null && searchQuery.isNotEmpty) {
      _bloc.add(SearchCourses(q: searchQuery));
    } else if (subjectId != null) {
      _bloc.add(LoadSubjectCourses(subjectId: subjectId));
    } else {
      _bloc.add(LoadMyCourses());
    }
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _exploreCourses(BuildContext context) {
    Navigator.of(context).pop();
    MainTabNavigation.instance.jumpToTab(0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final title = widget.param?.subjectTitle?.isNotEmpty == true
        ? widget.param!.subjectTitle!
        : 'courses.title'.tr();

    return BlocProvider.value(
      value: _bloc,
      child: BlocListener<CoursesBloc, CoursesState>(
        listenWhen: (p, c) =>
            (p.myCoursesStatus != c.myCoursesStatus &&
                c.myCoursesStatus == BlocStatus.failed) ||
            (p.subjectCoursesStatus != c.subjectCoursesStatus &&
                c.subjectCoursesStatus == BlocStatus.failed),
        listener: (context, state) {
          AppToast.showToast(
            context: context,
            message: state.errorMessage ?? 'profile.load_failed'.tr(),
            type: ToastificationType.error,
          );
        },
        child: Scaffold(
          backgroundColor: colors.brandDark,
          appBar: AppBar(title: Text(title)),
          body: CoursesListBody(
            onExploreCourses: () => _exploreCourses(context),
            useSubjectCourses:
                widget.param?.subjectId != null ||
                (widget.param?.searchQuery?.isNotEmpty ?? false),
          ),
        ),
      ),
    );
  }
}
