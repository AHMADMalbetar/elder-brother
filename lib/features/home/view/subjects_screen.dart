import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../courses/view/course_details_screen.dart';
import '../data/mock_home.dart';
import 'widgets/subject_list_tile.dart';

class SubjectsScreenParam {
  const SubjectsScreenParam({
    required this.yearId,
    required this.yearTitleKey,
  });

  final String yearId;
  final String yearTitleKey;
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
  late final List<MockSubject> _allSubjects;
  late List<MockSubject> _filteredSubjects;

  @override
  void initState() {
    super.initState();
    final yearId = widget.param?.yearId ?? MockHome.years.first.id;
    _allSubjects = MockHome.subjectsForYear(yearId);
    _filteredSubjects = _allSubjects;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController
      ..removeListener(_onSearchChanged)
      ..dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredSubjects = _allSubjects;
        return;
      }
      _filteredSubjects = _allSubjects.where((subject) {
        return subject.titleKey.tr().toLowerCase().contains(query);
      }).toList();
    });
  }

  void _comingSoon() {
    AppToast.showToast(
      context: context,
      message: 'profile.coming_soon'.tr(),
      type: ToastificationType.info,
    );
  }

  void _openCourseDetails(MockSubject subject) {
    context.pushRoute(
      '/course-details',
      arguments: CourseDetailsScreenParam(
        courseId: subject.id,
        isSubscribed: false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final titleKey = widget.param?.yearTitleKey ?? 'home.year_1';
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.brandDark,
      appBar: AppBar(
        backgroundColor: colors.background,
        title: Text(
          titleKey.tr(),
          style: textTheme.headlineLarge?.copyWith(
            color: colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          icon: Icon(Icons.arrow_back, color: colors.primary),
        ),
        actions: [
          IconButton(
            onPressed: _comingSoon,
            icon: Icon(Icons.notifications_outlined, color: colors.primary),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTheme.gutter,
              AppTheme.gutter,
              AppTheme.gutter,
              8,
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'home.subjects_search_hint'.tr(),
                prefixIcon: Icon(
                  Icons.search,
                  color: colors.onSurfaceVariant,
                ),
                filled: true,
                fillColor: colors.surfaceContainerLow,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                  borderSide: BorderSide(color: colors.secondaryContainer),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                  borderSide: BorderSide(color: colors.secondaryContainer),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                  borderSide: BorderSide(color: colors.primary, width: 2),
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.gutter,
                8,
                AppTheme.gutter,
                24,
              ),
              itemCount: _filteredSubjects.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final subject = _filteredSubjects[index];
                return SubjectListTile(
                  subject: subject,
                  onTap: () => _openCourseDetails(subject),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
