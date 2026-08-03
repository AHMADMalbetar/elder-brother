import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../main/navigation/main_tab_navigation.dart';
import '../../protected_video/services/offline_download_manager.dart';
import '../../protected_video/services/protected_video_error_message.dart';
import '../data/course_file_launcher.dart';
import '../data/mock_course_details.dart';
import 'course_video_player_screen.dart';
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
class CourseDetailsScreen extends StatefulWidget {
  const CourseDetailsScreen({super.key, this.param});

  final CourseDetailsScreenParam? param;

  @override
  State<CourseDetailsScreen> createState() => _CourseDetailsScreenState();
}

class _CourseDetailsScreenState extends State<CourseDetailsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final MockCourseDetails _details;
  late final bool _isSubscribed;
  late final OfflineDownloadManager _downloadManager;
  final Set<int> _downloadedVideoIds = <int>{};
  String? _openingFileId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() {
        if (!_tabController.indexIsChanging && mounted) setState(() {});
      });
    _isSubscribed = widget.param?.isSubscribed ?? true;
    final raw = MockCourseDetails.forCourseId(
      widget.param?.courseId ?? 'course_math',
    );
    _details = MockCourseDetails.withSubscriptionLock(
      raw,
      isSubscribed: _isSubscribed,
    );
    _downloadManager = getIt<OfflineDownloadManager>()
      ..addListener(_onDownloadManagerChanged);
    unawaited(_loadDownloadedVideos());
  }

  @override
  void dispose() {
    _downloadManager.removeListener(_onDownloadManagerChanged);
    _tabController.dispose();
    super.dispose();
  }

  void _onDownloadManagerChanged() {
    if (!mounted) return;
    setState(() {});
    final hasActiveCourseDownload = _details.videos.any(
      (video) => _downloadManager.isDownloadingVideo(video.backendId),
    );
    if (!hasActiveCourseDownload) unawaited(_loadDownloadedVideos());
  }

  Future<void> _loadDownloadedVideos() async {
    final records = await _downloadManager.localStore.all();
    if (!mounted) return;
    setState(() {
      _downloadedVideoIds
        ..clear()
        ..addAll(records.where((record) => record.isPlayable).map((r) => r.videoId));
    });
  }

  void _goToQr() {
    Navigator.of(context).popUntil((route) => route.isFirst);
    MainTabNavigation.instance.jumpToTab(MainTabNavigation.qrTabIndex);
  }

  Future<void> _openVideo(MockCourseVideo video) async {
    if (video.isLocked) {
      _goToQr();
      return;
    }

    final offline = await _downloadManager.localStore.findCompletedByVideoId(
      video.backendId,
    );
    if (!mounted) return;
    if (offline != null) {
      context.pushRoute(
        '/course-video-player',
        arguments: CourseVideoPlayerParam(
          title: video.title,
          lessonLabel: video.lessonLabel ?? video.title,
          offlineDownloadId: offline.downloadId,
          startAt: Duration(seconds: video.watchedSeconds),
        ),
      );
      return;
    }

    Loading.show(context);
    try {
      final session = await _downloadManager.createOnlineSession(video.backendId);
      Loading.close();
      if (!mounted) return;
      context.pushRoute(
        '/course-video-player',
        arguments: CourseVideoPlayerParam(
          title: video.title,
          lessonLabel: video.lessonLabel ?? video.title,
          videoUrl: session.playbackUrl.toString(),
          protectedVideoId: video.backendId,
          signedUrlExpiresAt: session.expiresAt,
          startAt: Duration(seconds: video.watchedSeconds),
        ),
      );
    } catch (error) {
      Loading.close();
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: protectedVideoErrorMessage(error),
        type: ToastificationType.error,
      );
    }
  }

  Future<void> _playHero() async {
    final video = _details.firstUnlockedVideo;
    if (video == null) {
      _goToQr();
      return;
    }
    await _openVideo(video);
  }

  Future<void> _shareCourse() async {
    await SharePlus.instance.share(ShareParams(text: _details.title));
  }

  Future<void> _downloadVideo(MockCourseVideo video) async {
    if (!_isSubscribed) {
      _goToQr();
      return;
    }
    try {
      await _downloadManager.download(videoId: video.backendId);
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: 'courses.download_completed'.tr(),
        type: ToastificationType.success,
      );
    } catch (error) {
      if (!mounted) return;
      AppToast.showToast(
        context: context,
        message: protectedVideoErrorMessage(error),
        type: ToastificationType.error,
      );
    }
  }

  Future<void> _openFile(MockCourseFile file) async {
    if (!_isSubscribed) {
      _goToQr();
      return;
    }
    setState(() => _openingFileId = file.id);
    final result = await CourseFileLauncher.downloadAndOpen(file);
    if (!mounted) return;
    setState(() => _openingFileId = null);
    AppToast.showToast(
      context: context,
      message: result.success
          ? 'courses.file_opened'.tr()
          : (result.message?.isNotEmpty == true
              ? result.message!
              : 'courses.file_open_failed'.tr()),
      type: result.success
          ? ToastificationType.success
          : ToastificationType.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final showingVideos = _tabController.index == 0;

    return Scaffold(
      backgroundColor: colors.brandDark,
      appBar: CourseDetailsAppBar(
        title: 'courses.details_title'.tr(),
        onShare: _shareCourse,
      ),
      body: ListView(
        children: [
          CourseDetailsHero(
            heroAsset: _details.heroAsset,
            videoCount: _details.videoCount,
            fileCount: _details.fileCount,
            onPlay: _playHero,
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTheme.screenMargin,
              32,
              AppTheme.screenMargin,
              0,
            ),
            child: CourseDescriptionBlock(
              title: _details.title,
              description: _details.description,
            ),
          ),
          if (!_isSubscribed)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.screenMargin,
                32,
                AppTheme.screenMargin,
                0,
              ),
              child: CourseSubscribeCta(onTap: _goToQr),
            ),
          if (_isSubscribed)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.screenMargin,
                32,
                AppTheme.screenMargin,
                0,
              ),
              child: CourseProgressSection(progress: _details.progress),
            ),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.screenMargin,
            ),
            child: CourseContentSegmentTabs(
              controller: _tabController,
              videosLabel: 'courses.tab_videos'.tr(),
              filesLabel: 'courses.tab_files'.tr(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppTheme.screenMargin,
              24,
              AppTheme.screenMargin,
              32,
            ),
            child: showingVideos
                ? Column(
                    children: [
                      for (var index = 0;
                          index < _details.videos.length;
                          index++) ...[
                        if (index > 0) const SizedBox(height: 16),
                        CourseVideoTile(
                          video: _details.videos[index],
                          onTap: () => _openVideo(_details.videos[index]),
                          onDownload: () =>
                              _downloadVideo(_details.videos[index]),
                          downloadProgress: _downloadManager.progressForVideo(
                            _details.videos[index].backendId,
                          ),
                          isDownloaded: _downloadedVideoIds.contains(
                            _details.videos[index].backendId,
                          ),
                        ),
                      ],
                    ],
                  )
                : Column(
                    children: [
                      for (var index = 0;
                          index < _details.files.length;
                          index++) ...[
                        if (index > 0) const SizedBox(height: 16),
                        CourseFileTile(
                          file: _details.files[index],
                          isOpening: _openingFileId == _details.files[index].id,
                          onOpen: () => _openFile(_details.files[index]),
                        ),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
