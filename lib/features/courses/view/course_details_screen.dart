import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:open_filex/open_filex.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/security/sensitive_content_guard.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../downloads/data/download_error_sanitizer.dart';
import '../../downloads/data/models/downloaded_media_record.dart';
import '../../downloads/data/services/download_queue_service.dart';
import '../../downloads/data/services/offline_video_playback_service.dart';
import '../../downloads/data/source/downloads_local_data_source.dart';
import '../../main/navigation/main_tab_navigation.dart';
import '../data/models/course_details_model.dart';
import '../domain/usecases/get_file_download_url_use_case.dart';
import '../domain/usecases/get_playback_url_use_case.dart';
import 'course_pdf_viewer_screen.dart';
import 'course_video_player_screen.dart';
import 'manager/bloc/courses_bloc.dart';
import 'widgets/course_content_segment_tabs.dart';
import 'widgets/course_description_block.dart';
import 'widgets/course_details_app_bar.dart';
import 'widgets/course_details_hero.dart';
import 'widgets/course_file_tile.dart';
import 'widgets/course_progress_section.dart';
import 'widgets/course_subscribe_cta.dart';
import 'widgets/course_video_tile.dart';

class CourseDetailsScreenParam {
  const CourseDetailsScreenParam({
    required this.courseId,
    this.isSubscribed = true,
  });

  final String courseId;
  final bool isSubscribed;
}

@AutoRoutePage(path: '/course-details')
class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key, this.param});

  final CourseDetailsScreenParam? param;

  @override
  Widget build(BuildContext context) {
    return SensitiveContentGuard(child: _CourseDetailsContent(param: param));
  }
}

class _CourseDetailsContent extends StatefulWidget {
  const _CourseDetailsContent({this.param});

  final CourseDetailsScreenParam? param;

  @override
  State<_CourseDetailsContent> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<_CourseDetailsContent>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final CoursesBloc _bloc;
  late final int _courseId;
  late final DownloadsLocalDataSource _downloadsLocalDataSource;
  late final DownloadQueueService _downloadQueueService;
  late final OfflineVideoPlaybackService _offlineVideoPlaybackService;
  late final GetPlaybackUrlUseCase _getPlaybackUrlUseCase;
  late final GetFileDownloadUrlUseCase _getFileDownloadUrlUseCase;
  StreamSubscription<List<DownloadedMediaRecord>>? _downloadsSubscription;
  Map<String, DownloadedMediaRecord> _downloadRecordsByKey = const {};
  Set<String> _watchedDownloadMediaKeys = const {};
  String? _busyMediaKey;
  var _visibleTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(_handleTabSelection);
    _courseId = int.tryParse(widget.param?.courseId ?? '') ?? 0;
    _downloadsLocalDataSource = getIt<DownloadsLocalDataSource>();
    _downloadQueueService = getIt<DownloadQueueService>();
    _offlineVideoPlaybackService = getIt<OfflineVideoPlaybackService>();
    _getPlaybackUrlUseCase = getIt<GetPlaybackUrlUseCase>();
    _getFileDownloadUrlUseCase = getIt<GetFileDownloadUrlUseCase>();
    _bloc = getIt<CoursesBloc>()
      ..add(LoadCourseDetails(courseId: _courseId))
      ..add(LoadCourseContent(courseId: _courseId));
  }

  void _handleTabSelection() {
    if (_visibleTabIndex == _tabController.index) return;
    setState(() => _visibleTabIndex = _tabController.index);
  }

  @override
  void dispose() {
    _tabController.dispose();
    final downloadsSubscription = _downloadsSubscription;
    if (downloadsSubscription != null) {
      unawaited(downloadsSubscription.cancel());
    }
    _bloc.close();
    super.dispose();
  }

  void _goToQr() {
    Navigator.of(context).popUntil((route) => route.isFirst);
    MainTabNavigation.instance.jumpToTab(
      MainTabNavigation.qrTabIndex,
      duration: AppMotion.duration(context, AppMotion.standard),
    );
  }

  Future<void> _openVideo(CourseVideoModel video) async {
    final mediaKey = DownloadsLocalDataSource.videoKey(video.id);
    if (_busyMediaKey == mediaKey) return;
    if (video.isLocked) {
      _goToQr();
      return;
    }
    final record = await _downloadsLocalDataSource.getCompletedVideo(video.id);
    if (!mounted) return;
    if (record == null) {
      await _watchVideoOnline(video);
      return;
    }
    await _showVideoWatchOptions(video, record);
  }

  Future<void> _shareCourse(String title) async {
    await SharePlus.instance.share(ShareParams(text: title));
  }

  Future<void> _watchVideoOnline(
    CourseVideoModel video, {
    bool showDownloadAction = true,
  }) async {
    final key = DownloadsLocalDataSource.videoKey(video.id);
    setState(() => _busyMediaKey = key);
    final result = await _getPlaybackUrlUseCase(
      GetPlaybackUrlParams(videoId: video.id),
    );
    if (!mounted) return;
    setState(() => _busyMediaKey = null);
    await result.fold(
      (failure) async {
        AppToast.showToast(
          context: context,
          message: failure.message,
          type: ToastificationType.error,
        );
      },
      (playback) async {
        final streamUrl = playback.streamUrl;
        if (streamUrl == null || streamUrl.isEmpty) {
          AppToast.showToast(
            context: context,
            message: 'courses.media_unavailable'.tr(),
            type: ToastificationType.error,
          );
          return;
        }
        await Navigator.of(context).pushNamed(
          '/course-video-player',
          arguments: CourseVideoPlayerParam(
            title: video.title ?? '',
            lessonLabel: video.lessonLabel ?? '',
            videoUrl: streamUrl,
            videoId: video.id,
            courseId: _courseId,
            courseTitle: _bloc.state.details?.title,
            video: video,
            startAt: Duration(
              seconds: playback.startPositionSeconds == 0
                  ? video.lastPositionSeconds
                  : playback.startPositionSeconds,
            ),
            expiresAt: playback.expiresAt,
            showDownloadAction: showDownloadAction,
          ),
        );
      },
    );
  }

  Future<void> _showVideoWatchOptions(
    CourseVideoModel video,
    DownloadedMediaRecord record,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.offline_pin_outlined),
                title: Text('courses.watch_offline'.tr()),
                onTap: () async {
                  Navigator.of(sheetContext).pop();
                  await _openDownloadedVideo(video, record);
                },
              ),
              ListTile(
                leading: const Icon(Icons.wifi_outlined),
                title: Text('courses.watch_online'.tr()),
                onTap: () {
                  Navigator.of(context).pop();
                  _watchVideoOnline(video, showDownloadAction: false);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openDownloadedVideo(
    CourseVideoModel video,
    DownloadedMediaRecord record,
  ) async {
    try {
      final playbackFile = await _offlineVideoPlaybackService.preparePlayback(
        record,
      );
      if (!mounted) return;
      await Navigator.of(context).pushNamed(
        '/course-video-player',
        arguments: CourseVideoPlayerParam(
          title: record.title ?? video.title ?? '',
          lessonLabel: record.lessonLabel ?? video.lessonLabel ?? '',
          videoUrl: playbackFile.path,
          videoId: video.id,
          courseId: _courseId,
          courseTitle: _bloc.state.details?.title,
          video: video,
          startAt: Duration(
            seconds: record.lastPositionSeconds == 0
                ? video.lastPositionSeconds
                : record.lastPositionSeconds,
          ),
          isLocal: true,
          deleteLocalFileOnDispose: true,
        ),
      );
    } on OfflineVideoPlaybackException catch (error) {
      if (!mounted) return;
      _showDownloadOpenError(error.messageKey);
    } on Object {
      if (!mounted) return;
      _showDownloadOpenError('downloads.file_invalid');
    }
  }

  Future<void> _onVideoDownload(CourseVideoModel video) async {
    if (video.isLocked) {
      _goToQr();
      return;
    }
    if (!video.isDownloadable) {
      _showMediaUnavailable();
      return;
    }
    if (!_downloadQueueService.isSupportedPlatform) {
      _showUnsupportedDownloads();
      return;
    }
    final key = DownloadsLocalDataSource.videoKey(video.id);
    setState(() => _busyMediaKey = key);
    final record = await _downloadQueueService.enqueueVideo(
      courseId: _courseId,
      courseTitle: _bloc.state.details?.title,
      video: video,
    );
    if (!mounted) return;
    if (record.status == DownloadStatus.failed) {
      AppToast.showToast(
        context: context,
        message: _downloadErrorMessage(record),
        type: ToastificationType.error,
      );
      if (mounted) setState(() => _busyMediaKey = null);
      return;
    }
    AppToast.showToast(
      context: context,
      message: 'courses.download_started'.tr(),
      type: ToastificationType.success,
    );
    if (mounted) setState(() => _busyMediaKey = null);
  }

  Future<void> _openFile(CourseFileModel file) async {
    final mediaKey = DownloadsLocalDataSource.fileKey(file.id);
    if (_busyMediaKey == mediaKey) return;
    if (file.isLocked) {
      _goToQr();
      return;
    }
    final record = await _downloadsLocalDataSource.getCompletedFile(file.id);
    if (!mounted) return;
    if (record != null) {
      await _openDownloadedFile(record);
      return;
    }
    await _downloadFile(file);
  }

  Future<void> _downloadFile(CourseFileModel file) async {
    if (!file.isDownloadable) {
      _showMediaUnavailable();
      return;
    }
    if (!_downloadQueueService.isSupportedPlatform) {
      _showUnsupportedDownloads();
      return;
    }
    final key = DownloadsLocalDataSource.fileKey(file.id);
    setState(() => _busyMediaKey = key);
    final result = await _getFileDownloadUrlUseCase(
      GetFileDownloadUrlParams(fileId: file.id),
    );
    if (!mounted) return;
    await result.fold(
      (failure) async {
        AppToast.showToast(
          context: context,
          message: failure.message,
          type: ToastificationType.error,
        );
      },
      (authorization) async {
        final record = await _downloadQueueService.enqueueFile(
          courseId: _courseId,
          courseTitle: _bloc.state.details?.title,
          file: file,
          authorization: authorization,
        );
        if (!mounted) return;
        if (record.status == DownloadStatus.failed) {
          AppToast.showToast(
            context: context,
            message: _downloadErrorMessage(record),
            type: ToastificationType.error,
          );
          return;
        }
        AppToast.showToast(
          context: context,
          message: 'courses.download_started'.tr(),
          type: ToastificationType.success,
        );
      },
    );
    if (mounted) setState(() => _busyMediaKey = null);
  }

  Future<void> _openDownloadedFile(DownloadedMediaRecord record) async {
    final path = await _downloadsLocalDataSource.resolveLocalPath(record);
    if (!mounted) return;
    if (path == null) {
      AppToast.showToast(
        context: context,
        message: 'downloads.file_missing'.tr(),
        type: ToastificationType.error,
      );
      return;
    }
    if (record.isPdf) {
      await Navigator.of(context).pushNamed(
        '/course-pdf-viewer',
        arguments: CoursePdfViewerParam(mediaKey: record.mediaKey),
      );
      return;
    }
    await OpenFilex.open(path);
  }

  void _showMediaUnavailable() {
    AppToast.showToast(
      context: context,
      message: 'courses.media_unavailable'.tr(),
      type: ToastificationType.warning,
    );
  }

  void _showUnsupportedDownloads() {
    AppToast.showToast(
      context: context,
      message: 'downloads.unsupported_platform'.tr(),
      type: ToastificationType.warning,
    );
  }

  void _showDownloadOpenError(String messageKey) {
    AppToast.showToast(
      context: context,
      message: messageKey.tr(),
      type: ToastificationType.error,
    );
  }

  bool _isDownloadActive(DownloadedMediaRecord? record) {
    final status = record?.status;
    return status == DownloadStatus.queued ||
        status == DownloadStatus.running ||
        status == DownloadStatus.paused ||
        status == DownloadStatus.encrypting;
  }

  String? _downloadStatusLabel(DownloadedMediaRecord? record) {
    if (record == null) return null;
    switch (record.status) {
      case DownloadStatus.completed:
        return 'courses.downloaded'.tr();
      case DownloadStatus.queued:
        return 'downloads.status_queued'.tr();
      case DownloadStatus.running:
        return 'downloads.status_running'.tr();
      case DownloadStatus.paused:
        return 'downloads.status_paused'.tr();
      case DownloadStatus.failed:
        return 'downloads.status_failed'.tr();
      case DownloadStatus.canceled:
        return 'downloads.status_canceled'.tr();
      case DownloadStatus.encrypting:
        return 'downloads.status_encrypting'.tr();
      case DownloadStatus.expired:
        return 'downloads.status_expired'.tr();
    }
  }

  String _downloadErrorMessage(DownloadedMediaRecord record) {
    final errorMessage = sanitizeDownloadErrorMessage(record.errorMessage);
    if (errorMessage == null) return 'downloads.status_failed'.tr();
    return errorMessage.startsWith('downloads.')
        ? errorMessage.tr()
        : errorMessage;
  }

  void _watchDownloadsForContent(CourseContentModel content) {
    final mediaKeys = _downloadMediaKeysForContent(content);
    if (setEquals(mediaKeys, _watchedDownloadMediaKeys)) return;

    _watchedDownloadMediaKeys = mediaKeys;
    final downloadsSubscription = _downloadsSubscription;
    if (downloadsSubscription != null) {
      unawaited(downloadsSubscription.cancel());
    }

    if (mediaKeys.isEmpty) {
      if (_downloadRecordsByKey.isNotEmpty) {
        setState(() => _downloadRecordsByKey = const {});
      }
      return;
    }

    _downloadsSubscription = _downloadsLocalDataSource
        .watchByMediaKeys(mediaKeys)
        .listen(
          (records) {
            if (!mounted) return;
            setState(() {
              _downloadRecordsByKey = {
                for (final record in records) record.mediaKey: record,
              };
            });
          },
          onError: (_) {
            if (!mounted) return;
            setState(() => _downloadRecordsByKey = const {});
          },
        );
  }

  Set<String> _downloadMediaKeysForContent(CourseContentModel content) {
    return {
      for (final video in content.videos)
        DownloadsLocalDataSource.videoKey(video.id),
      for (final file in content.files)
        DownloadsLocalDataSource.fileKey(file.id),
    };
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final showingVideos = _visibleTabIndex == 0;

    return BlocProvider.value(
      value: _bloc,
      child: BlocConsumer<CoursesBloc, CoursesState>(
        listener: (context, state) {
          final content = state.content;
          if (state.contentStatus == BlocStatus.success && content != null) {
            _watchDownloadsForContent(content);
          }
        },
        builder: (context, state) {
          final details = state.details;
          final content = state.content;
          final isSubscribed =
              details?.isSubscribed ?? widget.param?.isSubscribed ?? false;
          final loading =
              (state.detailsStatus == BlocStatus.loading ||
                  state.contentStatus == BlocStatus.loading) &&
              details == null;

          if (loading) {
            return AppMotionSwitcher(
              child: Scaffold(
                key: const ValueKey('course-details-loading'),
                backgroundColor: colors.brandDark,
                appBar: CourseDetailsAppBar(
                  title: 'courses.details_title'.tr(),
                  onShare: () {},
                ),
                body: const Center(child: CircularProgressIndicator()),
              ),
            );
          }

          final videos = content?.videos ?? const [];
          final files = content?.files ?? const [];
          final title = details?.title ?? '';
          final progress =
              ((details?.progressPercentage ??
                          content?.progressPercentage ??
                          0) /
                      100)
                  .clamp(0.0, 1.0)
                  .toDouble();

          CourseVideoModel? firstUnlocked;
          for (final v in videos) {
            if (!v.isLocked) {
              firstUnlocked = v;
              break;
            }
          }

          return AppMotionSwitcher(
            child: Scaffold(
              key: const ValueKey('course-details-content'),
              backgroundColor: colors.brandDark,
              appBar: CourseDetailsAppBar(
                title: 'courses.details_title'.tr(),
                onShare: () => _shareCourse(title),
              ),
              body: RefreshIndicator(
                onRefresh: () async {
                  _bloc
                    ..add(LoadCourseDetails(courseId: _courseId))
                    ..add(LoadCourseContent(courseId: _courseId));
                  await Future<void>.delayed(const Duration(milliseconds: 400));
                },
                child: ListView(
                  children: [
                    AppEntrance(
                      child: CourseDetailsHero(
                        heroUrl: details?.heroUrl ?? details?.thumbnailUrl,
                        videoCount: videos.length,
                        fileCount: files.length,
                        onPlay: () {
                          if (firstUnlocked == null) {
                            _goToQr();
                          } else {
                            _openVideo(firstUnlocked);
                          }
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppTheme.screenMargin,
                        32,
                        AppTheme.screenMargin,
                        0,
                      ),
                      child: AppEntrance(
                        delay: const Duration(milliseconds: 35),
                        child: CourseDescriptionBlock(
                          title: title,
                          description:
                              details?.description ??
                              details?.shortDescription ??
                              '',
                        ),
                      ),
                    ),
                    if (!isSubscribed)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppTheme.screenMargin,
                          32,
                          AppTheme.screenMargin,
                          0,
                        ),
                        child: AppEntrance(
                          delay: const Duration(milliseconds: 70),
                          child: CourseSubscribeCta(onTap: _goToQr),
                        ),
                      ),
                    if (isSubscribed)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                          AppTheme.screenMargin,
                          32,
                          AppTheme.screenMargin,
                          0,
                        ),
                        child: AppEntrance(
                          delay: const Duration(milliseconds: 70),
                          child: CourseProgressSection(progress: progress),
                        ),
                      ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.screenMargin,
                      ),
                      child: AppEntrance(
                        delay: const Duration(milliseconds: 100),
                        child: CourseContentSegmentTabs(
                          controller: _tabController,
                          videosLabel: 'courses.tab_videos'.tr(),
                          filesLabel: 'courses.tab_files'.tr(),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppTheme.screenMargin,
                        24,
                        AppTheme.screenMargin,
                        32,
                      ),
                      child: AppMotionSwitcher(
                        alignment: AlignmentDirectional.topStart,
                        child: KeyedSubtree(
                          key: ValueKey(showingVideos),
                          child: showingVideos
                              ? Column(
                                  children: [
                                    for (var i = 0; i < videos.length; i++) ...[
                                      if (i > 0) const SizedBox(height: 16),
                                      Builder(
                                        builder: (context) {
                                          final video = videos[i];
                                          final key =
                                              DownloadsLocalDataSource.videoKey(
                                                video.id,
                                              );
                                          final record =
                                              _downloadRecordsByKey[key];
                                          final active = _isDownloadActive(
                                            record,
                                          );
                                          final completed =
                                              record?.status ==
                                              DownloadStatus.completed;
                                          return CourseVideoTile(
                                            video: video,
                                            onTap: () => _openVideo(video),
                                            onDownload: () =>
                                                _onVideoDownload(video),
                                            isDownloaded: completed,
                                            isDownloading: active,
                                            isDownloadBusy:
                                                _busyMediaKey == key,
                                            downloadStatusLabel:
                                                _downloadStatusLabel(record),
                                          );
                                        },
                                      ),
                                    ],
                                  ],
                                )
                              : Column(
                                  children: [
                                    for (var i = 0; i < files.length; i++) ...[
                                      if (i > 0) const SizedBox(height: 16),
                                      Builder(
                                        builder: (context) {
                                          final file = files[i];
                                          final key =
                                              DownloadsLocalDataSource.fileKey(
                                                file.id,
                                              );
                                          final record =
                                              _downloadRecordsByKey[key];
                                          final active = _isDownloadActive(
                                            record,
                                          );
                                          final completed =
                                              record?.status ==
                                              DownloadStatus.completed;
                                          return CourseFileTile(
                                            file: file,
                                            onOpen: () => _openFile(file),
                                            isOpening: _busyMediaKey == key,
                                            isDownloaded: completed,
                                            isDownloading: active,
                                            statusLabel: _downloadStatusLabel(
                                              record,
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
