import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/home_model.dart';
import '../../../data/models/notification_model.dart';
import '../../../data/models/subject_model.dart';
import '../../../domain/usecases/get_home_use_case.dart';
import '../../../domain/usecases/get_subjects_use_case.dart';
import '../../../domain/usecases/notification_use_cases.dart';

part 'home_event.dart';
part 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(
    this.getHomeUseCase,
    this.getSubjectsUseCase,
    this.getNotificationsUseCase,
    this.markNotificationReadUseCase,
    this.markAllNotificationsReadUseCase,
  ) : super(const HomeState()) {
    on<LoadHomeEvent>(_loadHome);
    on<LoadSubjectsEvent>(_loadSubjects);
    on<LoadNotificationsEvent>(_loadNotifications);
    on<MarkNotificationReadEvent>(_markRead);
    on<MarkAllNotificationsReadEvent>(_markAllRead);
  }

  final GetHomeUseCase getHomeUseCase;
  final GetSubjectsUseCase getSubjectsUseCase;
  final GetNotificationsUseCase getNotificationsUseCase;
  final MarkNotificationReadUseCase markNotificationReadUseCase;
  final MarkAllNotificationsReadUseCase markAllNotificationsReadUseCase;

  Future<void> _loadHome(LoadHomeEvent event, Emitter<HomeState> emit) async {
    emit(state.copyWith(homeStatus: BlocStatus.loading));
    final res = await getHomeUseCase(NoParams());
    res.fold(
      (l) => emit(
        state.copyWith(homeStatus: BlocStatus.failed, errorMessage: l.message),
      ),
      (r) => emit(
        state.copyWith(
          homeStatus: BlocStatus.success,
          home: r,
          unreadCount: r.unreadNotificationsCount,
        ),
      ),
    );
  }

  Future<void> _loadSubjects(
    LoadSubjectsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(subjectsStatus: BlocStatus.loading));
    final res = await getSubjectsUseCase(
      GetSubjectsParams(academicYearId: event.academicYearId, q: event.q),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          subjectsStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) =>
          emit(state.copyWith(subjectsStatus: BlocStatus.success, subjects: r)),
    );
  }

  Future<void> _loadNotifications(
    LoadNotificationsEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.copyWith(notificationsStatus: BlocStatus.loading));
    final res = await getNotificationsUseCase(NoParams());
    res.fold(
      (l) => emit(
        state.copyWith(
          notificationsStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          notificationsStatus: BlocStatus.success,
          notifications: r,
        ),
      ),
    );
  }

  Future<void> _markRead(
    MarkNotificationReadEvent event,
    Emitter<HomeState> emit,
  ) async {
    final previous = state.notifications;
    final optimistic = previous
        .map((n) => n.id == event.id ? n.copyWith(isRead: true) : n)
        .toList();
    emit(state.copyWith(notifications: optimistic));
    final res = await markNotificationReadUseCase(event.id);
    res.fold(
      (l) => emit(
        state.copyWith(notifications: previous, errorMessage: l.message),
      ),
      (_) {
        final unread = optimistic.where((n) => !n.isRead).length;
        emit(state.copyWith(unreadCount: unread));
      },
    );
  }

  Future<void> _markAllRead(
    MarkAllNotificationsReadEvent event,
    Emitter<HomeState> emit,
  ) async {
    final previous = state.notifications;
    final optimistic = previous.map((n) => n.copyWith(isRead: true)).toList();
    emit(state.copyWith(notifications: optimistic, unreadCount: 0));
    final res = await markAllNotificationsReadUseCase(NoParams());
    res.fold(
      (l) => emit(
        state.copyWith(notifications: previous, errorMessage: l.message),
      ),
      (_) {},
    );
  }
}
