import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/course_details_model.dart';
import '../repository/courses_repo.dart';

@lazySingleton
class GetPlaybackUrlUseCase
    implements UseCase<PlaybackUrlModel, GetPlaybackUrlParams> {
  GetPlaybackUrlUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<PlaybackUrlModel> call(GetPlaybackUrlParams params) =>
      courses.getPlaybackUrl(params.videoId, body: params.getBody());
}

class GetPlaybackUrlParams with Params {
  GetPlaybackUrlParams({
    required this.videoId,
    this.quality = 'auto',
    this.deviceId,
    this.resume = true,
  });

  final int videoId;
  final String quality;
  final String? deviceId;
  final bool resume;

  @override
  BodyMap getBody() => {
    'quality': quality,
    'resume': resume,
    if (deviceId != null && deviceId!.isNotEmpty) 'device_id': deviceId,
  };
}
