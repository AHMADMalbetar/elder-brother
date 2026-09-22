import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../domain/usecases/save_video_progress_use_case.dart';
import '../models/course_details_model.dart';
import '../models/course_summary_model.dart';

@lazySingleton
class CoursesRemoteDataSource with HandlingApiManager {
  CoursesRemoteDataSource({required this.dioNetwork});

  final DioNetwork dioNetwork;

  Future<List<CourseSummaryModel>> getSubjectCourses(int subjectId) {
    return wrapHandlingApi(
      tryCall: () =>
          dioNetwork.getData(endPoint: ApiEndpoints.subjectCourses(subjectId)),
      jsonConvert: courseSummaryListFromJson,
    );
  }

  Future<List<CourseSummaryModel>> getMyCourses() {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(endPoint: ApiEndpoints.myCourses),
      jsonConvert: courseSummaryListFromJson,
    );
  }

  Future<List<CourseSummaryModel>> searchCourses({String? q}) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(
        endPoint: ApiEndpoints.courses,
        params: {if (q != null && q.isNotEmpty) 'q': q},
      ),
      jsonConvert: courseSummaryListFromJson,
    );
  }

  Future<CourseDetailsModel> getCourseDetails(int courseId) {
    return wrapHandlingApi(
      tryCall: () =>
          dioNetwork.getData(endPoint: ApiEndpoints.courseDetails(courseId)),
      jsonConvert: courseDetailsModelFromJson,
    );
  }

  Future<CourseContentModel> getCourseContent(int courseId) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(
        endPoint: ApiEndpoints.courseContent(courseId),
        params: const {'type': 'all'},
      ),
      jsonConvert: courseContentModelFromJson,
    );
  }

  Future<PlaybackUrlModel> getPlaybackUrl(
    int videoId, {
    Map<String, dynamic> body = const {},
  }) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.videoPlayback(videoId),
        data: body,
      ),
      jsonConvert: playbackUrlModelFromJson,
    );
  }

  Future<void> saveVideoProgress(SaveVideoProgressParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.putData(
        endPoint: ApiEndpoints.videoProgress(params.videoId),
        data: params.getBody(),
      ),
      jsonConvert: (_) {},
    );
  }

  Future<void> completeVideo(int videoId) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.videoComplete(videoId),
        data: const {},
      ),
      jsonConvert: (_) {},
    );
  }

  Future<DownloadUrlModel> getVideoDownloadUrl(
    int videoId, {
    Map<String, dynamic> body = const {},
  }) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.videoDownload(videoId),
        data: body,
      ),
      jsonConvert: downloadUrlModelFromJson,
    );
  }

  Future<DownloadUrlModel> getFileDownloadUrl(int fileId) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.fileDownload(fileId),
        data: const {},
      ),
      jsonConvert: downloadUrlModelFromJson,
    );
  }
}
