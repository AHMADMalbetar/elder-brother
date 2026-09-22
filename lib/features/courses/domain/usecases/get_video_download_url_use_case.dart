import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_details_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetVideoDownloadUrlUseCase
    implements UseCase<DownloadUrlModel, GetVideoDownloadUrlParams> {
  GetVideoDownloadUrlUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<DownloadUrlModel> call(GetVideoDownloadUrlParams params) =>
      courses.getVideoDownloadUrl(params.videoId, body: params.getBody());
}

class GetVideoDownloadUrlParams with Params {
  GetVideoDownloadUrlParams({required this.videoId, this.quality = 'auto'});

  final int videoId;
  final String quality;

  @override
  BodyMap getBody() => {'quality': quality};
}
