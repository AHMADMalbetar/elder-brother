import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_summary_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetSubjectCoursesUseCase
    implements UseCase<List<CourseSummaryModel>, GetSubjectCoursesParams> {
  GetSubjectCoursesUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<List<CourseSummaryModel>> call(GetSubjectCoursesParams params) =>
      courses.getSubjectCourses(params.subjectId);
}

class GetSubjectCoursesParams {
  GetSubjectCoursesParams({required this.subjectId});

  final int subjectId;
}
