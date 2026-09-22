import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_summary_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class SearchCoursesUseCase
    implements UseCase<List<CourseSummaryModel>, SearchCoursesParams> {
  SearchCoursesUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<List<CourseSummaryModel>> call(SearchCoursesParams params) =>
      courses.searchCourses(q: params.q);
}

class SearchCoursesParams {
  SearchCoursesParams({this.q});

  final String? q;
}
