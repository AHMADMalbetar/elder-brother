import 'package:common_package/helpers/typedef.dart';

import '../../data/models/course_details_model.dart';
import '../../data/models/course_summary_model.dart';
import '../usecases/save_video_progress_use_case.dart';

abstract class CoursesRepo {
  DataResponse<List<CourseSummaryModel>> getSubjectCourses(int subjectId);

  DataResponse<List<CourseSummaryModel>> getMyCourses();

  DataResponse<List<CourseSummaryModel>> searchCourses({String? q});

  DataResponse<CourseDetailsModel> getCourseDetails(int courseId);

  DataResponse<CourseContentModel> getCourseContent(int courseId);

  DataResponse<PlaybackUrlModel> getPlaybackUrl(
    int videoId, {
    Map<String, dynamic> body = const {},
  });

  DataResponse<void> saveVideoProgress(SaveVideoProgressParams params);

  DataResponse<void> completeVideo(int videoId);

  DataResponse<DownloadUrlModel> getVideoDownloadUrl(
    int videoId, {
    Map<String, dynamic> body = const {},
  });

  DataResponse<DownloadUrlModel> getFileDownloadUrl(int fileId);
}
