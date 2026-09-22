import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_details_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetFileDownloadUrlUseCase
    implements UseCase<DownloadUrlModel, GetFileDownloadUrlParams> {
  GetFileDownloadUrlUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<DownloadUrlModel> call(GetFileDownloadUrlParams params) =>
      courses.getFileDownloadUrl(params.fileId);
}

class GetFileDownloadUrlParams {
  GetFileDownloadUrlParams({required this.fileId});

  final int fileId;
}
