import 'package:common_package/helpers/typedef.dart';

import '../../../courses/data/models/course_summary_model.dart';
import '../../data/models/home_model.dart';
import '../../data/models/notification_model.dart';
import '../../data/models/subject_model.dart';

abstract class HomeRepo {
  DataResponse<HomeModel> getHome({int featuredLimit = 10});

  DataResponse<List<SubjectModel>> getSubjects(int academicYearId, {String? q});

  DataResponse<List<CourseSummaryModel>> searchCourses({String? q});

  DataResponse<List<NotificationModel>> getNotifications();

  DataResponse<UnreadCountModel> getUnreadCount();

  DataResponse<NotificationModel> markNotificationRead(String id);

  DataResponse<void> markAllNotificationsRead();
}
