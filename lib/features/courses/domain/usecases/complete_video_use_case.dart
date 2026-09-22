import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../repository/courses_repo.dart';

@lazySingleton
class CompleteVideoUseCase implements UseCase<void, CompleteVideoParams> {
  CompleteVideoUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<void> call(CompleteVideoParams params) =>
      courses.completeVideo(params.videoId);
}

class CompleteVideoParams {
  CompleteVideoParams({required this.videoId});

  final int videoId;
}
