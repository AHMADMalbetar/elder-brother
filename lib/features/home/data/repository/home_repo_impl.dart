import 'package:common_package/helpers/error_handler.dart';
import 'package:common_package/helpers/typedef.dart';
import 'package:injectable/injectable.dart';

import '../../../courses/data/models/course_summary_model.dart';
import '../../domain/repository/home_repo.dart';
import '../models/home_model.dart';
import '../models/notification_model.dart';
import '../models/subject_model.dart';
import '../source/home_remote_data_source.dart';

@LazySingleton(as: HomeRepo)
class HomeRepoImpl with HandlingException implements HomeRepo {
  HomeRepoImpl({required this.homeRemoteDataSource});

  final HomeRemoteDataSource homeRemoteDataSource;

  @override
  DataResponse<HomeModel> getHome({int featuredLimit = 10}) {
    return wrapHandlingException(
      tryCall: () => homeRemoteDataSource.getHome(featuredLimit: featuredLimit),
    );
  }

  @override
  DataResponse<List<SubjectModel>> getSubjects(
    int academicYearId, {
    String? q,
  }) {
    return wrapHandlingException(
      tryCall: () => homeRemoteDataSource.getSubjects(academicYearId, q: q),
    );
  }

  @override
  DataResponse<List<CourseSummaryModel>> searchCourses({String? q}) {
    return wrapHandlingException(
      tryCall: () => homeRemoteDataSource.searchCourses(q: q),
    );
  }

  @override
  DataResponse<List<NotificationModel>> getNotifications() {
    return wrapHandlingException(
      tryCall: homeRemoteDataSource.getNotifications,
    );
  }

  @override
  DataResponse<UnreadCountModel> getUnreadCount() {
    return wrapHandlingException(tryCall: homeRemoteDataSource.getUnreadCount);
  }

  @override
  DataResponse<NotificationModel> markNotificationRead(String id) {
    return wrapHandlingException(
      tryCall: () => homeRemoteDataSource.markNotificationRead(id),
    );
  }

  @override
  DataResponse<void> markAllNotificationsRead() {
    return wrapHandlingException(
      tryCall: homeRemoteDataSource.markAllNotificationsRead,
    );
  }
}
