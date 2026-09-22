import 'package:common_package/helpers/error_handler.dart';
import 'package:common_package/helpers/typedef.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repository/courses_repo.dart';
import '../../domain/usecases/save_video_progress_use_case.dart';
import '../models/course_details_model.dart';
import '../models/course_summary_model.dart';
import '../source/courses_remote_data_source.dart';

@LazySingleton(as: CoursesRepo)
class CoursesRepoImpl with HandlingException implements CoursesRepo {
  CoursesRepoImpl({required this.coursesRemoteDataSource});

  final CoursesRemoteDataSource coursesRemoteDataSource;

  @override
  DataResponse<List<CourseSummaryModel>> getSubjectCourses(int subjectId) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.getSubjectCourses(subjectId),
    );
  }

  @override
  DataResponse<List<CourseSummaryModel>> getMyCourses() {
    return wrapHandlingException(tryCall: coursesRemoteDataSource.getMyCourses);
  }

  @override
  DataResponse<List<CourseSummaryModel>> searchCourses({String? q}) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.searchCourses(q: q),
    );
  }

  @override
  DataResponse<CourseDetailsModel> getCourseDetails(int courseId) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.getCourseDetails(courseId),
    );
  }

  @override
  DataResponse<CourseContentModel> getCourseContent(int courseId) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.getCourseContent(courseId),
    );
  }

  @override
  DataResponse<PlaybackUrlModel> getPlaybackUrl(
    int videoId, {
    Map<String, dynamic> body = const {},
  }) {
    return wrapHandlingException(
      tryCall: () =>
          coursesRemoteDataSource.getPlaybackUrl(videoId, body: body),
    );
  }

  @override
  DataResponse<void> saveVideoProgress(SaveVideoProgressParams params) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.saveVideoProgress(params),
    );
  }

  @override
  DataResponse<void> completeVideo(int videoId) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.completeVideo(videoId),
    );
  }

  @override
  DataResponse<DownloadUrlModel> getVideoDownloadUrl(
    int videoId, {
    Map<String, dynamic> body = const {},
  }) {
    return wrapHandlingException(
      tryCall: () =>
          coursesRemoteDataSource.getVideoDownloadUrl(videoId, body: body),
    );
  }

  @override
  DataResponse<DownloadUrlModel> getFileDownloadUrl(int fileId) {
    return wrapHandlingException(
      tryCall: () => coursesRemoteDataSource.getFileDownloadUrl(fileId),
    );
  }
}
