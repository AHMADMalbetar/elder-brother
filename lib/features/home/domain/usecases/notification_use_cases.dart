import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/notification_model.dart';
import '../repository/home_repo.dart';

@lazySingleton
class GetNotificationsUseCase
    implements UseCase<List<NotificationModel>, NoParams> {
  GetNotificationsUseCase({required this.home});

  final HomeRepo home;

  @override
  DataResponse<List<NotificationModel>> call(NoParams params) =>
      home.getNotifications();
}

@lazySingleton
class MarkNotificationReadUseCase
    implements UseCase<NotificationModel, String> {
  MarkNotificationReadUseCase({required this.home});

  final HomeRepo home;

  @override
  DataResponse<NotificationModel> call(String id) =>
      home.markNotificationRead(id);
}

@lazySingleton
class MarkAllNotificationsReadUseCase implements UseCase<void, NoParams> {
  MarkAllNotificationsReadUseCase({required this.home});

  final HomeRepo home;

  @override
  DataResponse<void> call(NoParams params) => home.markAllNotificationsRead();
}
