part of 'home_bloc.dart';

abstract class HomeEvent {}

class LoadHomeEvent extends HomeEvent {}

class LoadSubjectsEvent extends HomeEvent {
  LoadSubjectsEvent({required this.academicYearId, this.q});

  final int academicYearId;
  final String? q;
}

class LoadNotificationsEvent extends HomeEvent {}

class MarkNotificationReadEvent extends HomeEvent {
  MarkNotificationReadEvent({required this.id});

  final String id;
}

class MarkAllNotificationsReadEvent extends HomeEvent {}
