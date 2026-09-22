import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../main/navigation/main_tab_navigation.dart';
import 'courses_list_body.dart';
import 'manager/bloc/courses_bloc.dart';

class CoursesTabContent extends StatefulWidget {
  const CoursesTabContent({super.key});

  @override
  State<CoursesTabContent> createState() => _CoursesTabContentState();
}

class _CoursesTabContentState extends State<CoursesTabContent> {
  late final CoursesBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<CoursesBloc>()..add(LoadMyCourses());
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  void _exploreCourses() {
    MainTabNavigation.instance.jumpToTab(0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        backgroundColor: colors.brandDark,
        appBar: AppBar(title: Text('courses.title'.tr())),
        body: CoursesListBody(onExploreCourses: _exploreCourses),
      ),
    );
  }
}
