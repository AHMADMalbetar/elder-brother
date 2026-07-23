import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../main/navigation/main_tab_navigation.dart';
import 'courses_list_body.dart';

class CoursesTabContent extends StatelessWidget {
  const CoursesTabContent({super.key});

  void _exploreCourses() {
    MainTabNavigation.instance.jumpToTab(0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.brandDark,
      appBar: AppBar(
        title: Text('courses.title'.tr()),
      ),
      body: CoursesListBody(onExploreCourses: _exploreCourses),
    );
  }
}
