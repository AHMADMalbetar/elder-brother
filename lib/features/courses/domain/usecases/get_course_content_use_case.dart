import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_details_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetCourseContentUseCase
    implements UseCase<CourseContentModel, GetCourseContentParams> {
  GetCourseContentUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<CourseContentModel> call(GetCourseContentParams params) =>
      courses.getCourseContent(params.courseId);
}

class GetCourseContentParams {
  GetCourseContentParams({required this.courseId});

  final int courseId;
}
