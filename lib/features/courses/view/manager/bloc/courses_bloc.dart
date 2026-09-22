import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/course_details_model.dart';
import '../../../data/models/course_summary_model.dart';
import '../../../domain/usecases/complete_video_use_case.dart';
import '../../../domain/usecases/get_course_content_use_case.dart';
import '../../../domain/usecases/get_course_details_use_case.dart';
import '../../../domain/usecases/get_file_download_url_use_case.dart';
import '../../../domain/usecases/get_my_courses_use_case.dart';
import '../../../domain/usecases/get_playback_url_use_case.dart';
import '../../../domain/usecases/get_subject_courses_use_case.dart';
import '../../../domain/usecases/get_video_download_url_use_case.dart';
import '../../../domain/usecases/save_video_progress_use_case.dart';
import '../../../domain/usecases/search_courses_use_case.dart';

part 'courses_event.dart';
part 'courses_state.dart';

@injectable
class CoursesBloc extends Bloc<CoursesEvent, CoursesState> {
  CoursesBloc(
    this.getMyCoursesUseCase,
    this.getSubjectCoursesUseCase,
    this.searchCoursesUseCase,
    this.getCourseDetailsUseCase,
    this.getCourseContentUseCase,
    this.getPlaybackUrlUseCase,
    this.saveVideoProgressUseCase,
    this.completeVideoUseCase,
    this.getVideoDownloadUrlUseCase,
    this.getFileDownloadUrlUseCase,
  ) : super(const CoursesState()) {
    on<LoadMyCourses>(_loadMyCourses);
    on<LoadSubjectCourses>(_loadSubjectCourses);
    on<SearchCourses>(_searchCourses);
    on<LoadCourseDetails>(_loadCourseDetails);
    on<LoadCourseContent>(_loadCourseContent);
    on<RequestPlaybackUrl>(_requestPlaybackUrl);
    on<SaveProgress>(_saveProgress);
    on<CompleteVideo>(_completeVideo);
    on<RequestVideoDownload>(_requestVideoDownload);
    on<RequestFileDownload>(_requestFileDownload);
  }

  final GetMyCoursesUseCase getMyCoursesUseCase;
  final GetSubjectCoursesUseCase getSubjectCoursesUseCase;
  final SearchCoursesUseCase searchCoursesUseCase;
  final GetCourseDetailsUseCase getCourseDetailsUseCase;
  final GetCourseContentUseCase getCourseContentUseCase;
  final GetPlaybackUrlUseCase getPlaybackUrlUseCase;
  final SaveVideoProgressUseCase saveVideoProgressUseCase;
  final CompleteVideoUseCase completeVideoUseCase;
  final GetVideoDownloadUrlUseCase getVideoDownloadUrlUseCase;
  final GetFileDownloadUrlUseCase getFileDownloadUrlUseCase;

  Future<void> _loadMyCourses(
    LoadMyCourses event,
    Emitter<CoursesState> emit,
  ) async {
    emit(state.copyWith(myCoursesStatus: BlocStatus.loading, clearError: true));
    final res = await getMyCoursesUseCase(NoParams());
    res.fold(
      (l) => emit(
        state.copyWith(
          myCoursesStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(myCoursesStatus: BlocStatus.success, myCourses: r),
      ),
    );
  }

  Future<void> _loadSubjectCourses(
    LoadSubjectCourses event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(
        subjectCoursesStatus: BlocStatus.loading,
        clearError: true,
      ),
    );
    final res = await getSubjectCoursesUseCase(
      GetSubjectCoursesParams(subjectId: event.subjectId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          subjectCoursesStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          subjectCoursesStatus: BlocStatus.success,
          subjectCourses: r,
        ),
      ),
    );
  }

  Future<void> _searchCourses(
    SearchCourses event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(
        subjectCoursesStatus: BlocStatus.loading,
        clearError: true,
      ),
    );
    final res = await searchCoursesUseCase(SearchCoursesParams(q: event.q));
    res.fold(
      (l) => emit(
        state.copyWith(
          subjectCoursesStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(
          subjectCoursesStatus: BlocStatus.success,
          subjectCourses: r,
        ),
      ),
    );
  }

  Future<void> _loadCourseDetails(
    LoadCourseDetails event,
    Emitter<CoursesState> emit,
  ) async {
    emit(state.copyWith(detailsStatus: BlocStatus.loading, clearError: true));
    final res = await getCourseDetailsUseCase(
      GetCourseDetailsParams(courseId: event.courseId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          detailsStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) =>
          emit(state.copyWith(detailsStatus: BlocStatus.success, details: r)),
    );
  }

  Future<void> _loadCourseContent(
    LoadCourseContent event,
    Emitter<CoursesState> emit,
  ) async {
    emit(state.copyWith(contentStatus: BlocStatus.loading, clearError: true));
    final res = await getCourseContentUseCase(
      GetCourseContentParams(courseId: event.courseId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          contentStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) =>
          emit(state.copyWith(contentStatus: BlocStatus.success, content: r)),
    );
  }

  Future<void> _requestPlaybackUrl(
    RequestPlaybackUrl event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(playbackUrlStatus: BlocStatus.loading, clearError: true),
    );
    final res = await getPlaybackUrlUseCase(
      GetPlaybackUrlParams(videoId: event.videoId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          playbackUrlStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(playbackUrlStatus: BlocStatus.success, playbackUrl: r),
      ),
    );
  }

  Future<void> _saveProgress(
    SaveProgress event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(saveProgressStatus: BlocStatus.loading, clearError: true),
    );
    final res = await saveVideoProgressUseCase(
      SaveVideoProgressParams(
        videoId: event.videoId,
        positionSeconds: event.position,
        watchedSeconds: event.watched,
        durationSeconds: event.duration,
      ),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          saveProgressStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (_) => emit(state.copyWith(saveProgressStatus: BlocStatus.success)),
    );
  }

  Future<void> _completeVideo(
    CompleteVideo event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(completeVideoStatus: BlocStatus.loading, clearError: true),
    );
    final res = await completeVideoUseCase(
      CompleteVideoParams(videoId: event.videoId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          completeVideoStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (_) => emit(state.copyWith(completeVideoStatus: BlocStatus.success)),
    );
  }

  Future<void> _requestVideoDownload(
    RequestVideoDownload event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(downloadUrlStatus: BlocStatus.loading, clearError: true),
    );
    final res = await getVideoDownloadUrlUseCase(
      GetVideoDownloadUrlParams(videoId: event.videoId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          downloadUrlStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(downloadUrlStatus: BlocStatus.success, downloadUrl: r),
      ),
    );
  }

  Future<void> _requestFileDownload(
    RequestFileDownload event,
    Emitter<CoursesState> emit,
  ) async {
    emit(
      state.copyWith(downloadUrlStatus: BlocStatus.loading, clearError: true),
    );
    final res = await getFileDownloadUrlUseCase(
      GetFileDownloadUrlParams(fileId: event.fileId),
    );
    res.fold(
      (l) => emit(
        state.copyWith(
          downloadUrlStatus: BlocStatus.failed,
          errorMessage: l.message,
        ),
      ),
      (r) => emit(
        state.copyWith(downloadUrlStatus: BlocStatus.success, downloadUrl: r),
      ),
    );
  }
}
