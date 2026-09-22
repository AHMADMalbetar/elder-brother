import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_summary_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetMyCoursesUseCase
    implements UseCase<List<CourseSummaryModel>, NoParams> {
  GetMyCoursesUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<List<CourseSummaryModel>> call(NoParams params) =>
      courses.getMyCourses();
}
