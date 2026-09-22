import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../courses/data/models/course_summary_model.dart';
import '../models/home_model.dart';
import '../models/notification_model.dart';
import '../models/subject_model.dart';

@lazySingleton
class HomeRemoteDataSource with HandlingApiManager {
  HomeRemoteDataSource({required this.dioNetwork});

  final DioNetwork dioNetwork;

  Future<HomeModel> getHome({int featuredLimit = 10}) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(
        endPoint: ApiEndpoints.home,
        params: {'featured_limit': featuredLimit},
      ),
      jsonConvert: homeModelFromJson,
    );
  }

  Future<List<SubjectModel>> getSubjects(int academicYearId, {String? q}) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(
        endPoint: ApiEndpoints.academicYearSubjects(academicYearId),
        params: {if (q != null && q.isNotEmpty) 'q': q},
      ),
      jsonConvert: subjectsListFromJson,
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

  Future<List<NotificationModel>> getNotifications() {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(endPoint: ApiEndpoints.notifications),
      jsonConvert: notificationsListFromJson,
    );
  }

  Future<UnreadCountModel> getUnreadCount() {
    return wrapHandlingApi(
      tryCall: () =>
          dioNetwork.getData(endPoint: ApiEndpoints.unreadNotifications),
      jsonConvert: unreadCountModelFromJson,
    );
  }

  Future<NotificationModel> markNotificationRead(String id) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.patchData(
        endPoint: ApiEndpoints.notificationRead(id),
        data: const {},
      ),
      jsonConvert: notificationModelFromJson,
    );
  }

  Future<void> markAllNotificationsRead() {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.markAllNotificationsRead,
        data: const {},
      ),
      jsonConvert: (_) {},
    );
  }
}
