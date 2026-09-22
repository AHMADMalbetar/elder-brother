import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../repository/courses_repo.dart';

@lazySingleton
class SaveVideoProgressUseCase
    implements UseCase<void, SaveVideoProgressParams> {
  SaveVideoProgressUseCase({required this.courses});

  final CoursesRepo courses;

  @override
  DataResponse<void> call(SaveVideoProgressParams params) =>
      courses.saveVideoProgress(params);
}

class SaveVideoProgressParams with Params {
  SaveVideoProgressParams({
    required this.videoId,
    required this.positionSeconds,
    required this.watchedSeconds,
    required this.durationSeconds,
  });

  final int videoId;
  final int positionSeconds;
  final int watchedSeconds;
  final int durationSeconds;

  @override
  BodyMap getBody() => {
    'position_seconds': positionSeconds,
    'watched_seconds': watchedSeconds,
    'duration_seconds': durationSeconds,
  };
}
