import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:toastification/toastification.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../main/navigation/main_tab_navigation.dart';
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
  String? _openingFileId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this)
      ..addListener(() {
        if (!_tabController.indexIsChanging) setState(() {});
      });
    _isSubscribed = widget.param?.isSubscribed ?? true;
    final raw = MockCourseDetails.forCourseId(
      widget.param?.courseId ?? 'course_math',
    );
    _details = MockCourseDetails.withSubscriptionLock(
      raw,
      isSubscribed: _isSubscribed,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _goToQr() {
    Navigator.of(context).popUntil((route) => route.isFirst);
    MainTabNavigation.instance.jumpToTab(MainTabNavigation.qrTabIndex);
  }

  void _openVideo(MockCourseVideo video) {
    if (video.isLocked) {
      _goToQr();
      return;
    }
    context.pushRoute(
      '/course-video-player',
      arguments: CourseVideoPlayerParam(
        title: video.title,
        lessonLabel: video.lessonLabel ?? video.title,
        videoUrl: video.videoUrl,
        startAt: Duration(seconds: video.watchedSeconds),
      ),
    );
  }

  void _playHero() {
    final video = _details.firstUnlockedVideo;
    if (video == null) {
      _goToQr();
      return;
    }
    _openVideo(video);
  }

  Future<void> _shareCourse() async {
    await SharePlus.instance.share(
      ShareParams(text: _details.title),
    );
  }

  void _onVideoDownload() {
    AppToast.showToast(
      context: context,
      message: 'courses.download_started'.tr(),
      type: ToastificationType.info,
    );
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
    if (result.success) {
      AppToast.showToast(
        context: context,
        message: 'courses.file_opened'.tr(),
        type: ToastificationType.success,
      );
    } else {
      AppToast.showToast(
        context: context,
        message: result.message?.isNotEmpty == true
            ? result.message!
            : 'courses.file_open_failed'.tr(),
        type: ToastificationType.error,
      );
    }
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
                      for (var i = 0; i < _details.videos.length; i++) ...[
                        if (i > 0) const SizedBox(height: 16),
                        CourseVideoTile(
                          video: _details.videos[i],
                          onTap: () => _openVideo(_details.videos[i]),
                          onDownload: _onVideoDownload,
                        ),
                      ],
                    ],
                  )
                : Column(
                    children: [
                      for (var i = 0; i < _details.files.length; i++) ...[
                        if (i > 0) const SizedBox(height: 16),
                        CourseFileTile(
                          file: _details.files[i],
                          isOpening: _openingFileId == _details.files[i].id,
                          onOpen: () => _openFile(_details.files[i]),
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
