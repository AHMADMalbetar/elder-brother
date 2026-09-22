part of 'courses_bloc.dart';

class CoursesState {
  const CoursesState({
    this.myCoursesStatus,
    this.subjectCoursesStatus,
    this.detailsStatus,
    this.contentStatus,
    this.playbackUrlStatus,
    this.saveProgressStatus,
    this.completeVideoStatus,
    this.downloadUrlStatus,
    this.myCourses = const [],
    this.subjectCourses = const [],
    this.details,
    this.content,
    this.playbackUrl,
    this.downloadUrl,
    this.errorMessage,
  });

  final BlocStatus? myCoursesStatus;
  final BlocStatus? subjectCoursesStatus;
  final BlocStatus? detailsStatus;
  final BlocStatus? contentStatus;
  final BlocStatus? playbackUrlStatus;
  final BlocStatus? saveProgressStatus;
  final BlocStatus? completeVideoStatus;
  final BlocStatus? downloadUrlStatus;
  final List<CourseSummaryModel> myCourses;
  final List<CourseSummaryModel> subjectCourses;
  final CourseDetailsModel? details;
  final CourseContentModel? content;
  final PlaybackUrlModel? playbackUrl;
  final DownloadUrlModel? downloadUrl;
  final String? errorMessage;

  CoursesState copyWith({
    BlocStatus? myCoursesStatus,
    BlocStatus? subjectCoursesStatus,
    BlocStatus? detailsStatus,
    BlocStatus? contentStatus,
    BlocStatus? playbackUrlStatus,
    BlocStatus? saveProgressStatus,
    BlocStatus? completeVideoStatus,
    BlocStatus? downloadUrlStatus,
    List<CourseSummaryModel>? myCourses,
    List<CourseSummaryModel>? subjectCourses,
    CourseDetailsModel? details,
    CourseContentModel? content,
    PlaybackUrlModel? playbackUrl,
    DownloadUrlModel? downloadUrl,
    String? errorMessage,
    bool clearError = false,
  }) {
    return CoursesState(
      myCoursesStatus: myCoursesStatus ?? this.myCoursesStatus,
      subjectCoursesStatus: subjectCoursesStatus ?? this.subjectCoursesStatus,
      detailsStatus: detailsStatus ?? this.detailsStatus,
      contentStatus: contentStatus ?? this.contentStatus,
      playbackUrlStatus: playbackUrlStatus ?? this.playbackUrlStatus,
      saveProgressStatus: saveProgressStatus ?? this.saveProgressStatus,
      completeVideoStatus: completeVideoStatus ?? this.completeVideoStatus,
      downloadUrlStatus: downloadUrlStatus ?? this.downloadUrlStatus,
      myCourses: myCourses ?? this.myCourses,
      subjectCourses: subjectCourses ?? this.subjectCourses,
      details: details ?? this.details,
      content: content ?? this.content,
      playbackUrl: playbackUrl ?? this.playbackUrl,
      downloadUrl: downloadUrl ?? this.downloadUrl,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
