part of 'home_bloc.dart';

class HomeState {
  const HomeState({
    this.homeStatus,
    this.subjectsStatus,
    this.notificationsStatus,
    this.home,
    this.subjects = const [],
    this.notifications = const [],
    this.unreadCount = 0,
    this.errorMessage,
  });

  final BlocStatus? homeStatus;
  final BlocStatus? subjectsStatus;
  final BlocStatus? notificationsStatus;
  final HomeModel? home;
  final List<SubjectModel> subjects;
  final List<NotificationModel> notifications;
  final int unreadCount;
  final String? errorMessage;

  HomeState copyWith({
    BlocStatus? homeStatus,
    BlocStatus? subjectsStatus,
    BlocStatus? notificationsStatus,
    HomeModel? home,
    List<SubjectModel>? subjects,
    List<NotificationModel>? notifications,
    int? unreadCount,
    String? errorMessage,
  }) {
    return HomeState(
      homeStatus: homeStatus ?? this.homeStatus,
      subjectsStatus: subjectsStatus ?? this.subjectsStatus,
      notificationsStatus: notificationsStatus ?? this.notificationsStatus,
      home: home ?? this.home,
      subjects: subjects ?? this.subjects,
      notifications: notifications ?? this.notifications,
      unreadCount: unreadCount ?? this.unreadCount,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
