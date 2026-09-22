part of 'courses_bloc.dart';

abstract class CoursesEvent {}

class LoadMyCourses extends CoursesEvent {}

class LoadSubjectCourses extends CoursesEvent {
  LoadSubjectCourses({required this.subjectId});

  final int subjectId;
}

class SearchCourses extends CoursesEvent {
  SearchCourses({this.q});

  final String? q;
}

class LoadCourseDetails extends CoursesEvent {
  LoadCourseDetails({required this.courseId});

  final int courseId;
}

class LoadCourseContent extends CoursesEvent {
  LoadCourseContent({required this.courseId});

  final int courseId;
}

class RequestPlaybackUrl extends CoursesEvent {
  RequestPlaybackUrl({required this.videoId});

  final int videoId;
}

class SaveProgress extends CoursesEvent {
  SaveProgress({
    required this.videoId,
    required this.position,
    required this.watched,
    required this.duration,
  });

  final int videoId;
  final int position;
  final int watched;
  final int duration;
}

class CompleteVideo extends CoursesEvent {
  CompleteVideo({required this.videoId});

  final int videoId;
}

class RequestVideoDownload extends CoursesEvent {
  RequestVideoDownload({required this.videoId});

  final int videoId;
}

class RequestFileDownload extends CoursesEvent {
  RequestFileDownload({required this.fileId});

  final int fileId;
}
