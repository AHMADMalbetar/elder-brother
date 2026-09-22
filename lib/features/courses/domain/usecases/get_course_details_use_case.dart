import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_details_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetCourseDetailsUseCase
    implements UseCase<CourseDetailsModel, GetCourseDetailsParams> {
  GetCourseDetailsUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<CourseDetailsModel> call(GetCourseDetailsParams params) =>
      courses.getCourseDetails(params.courseId);
}

class GetCourseDetailsParams {
  GetCourseDetailsParams({required this.courseId});

  final int courseId;
}
