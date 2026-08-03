import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toastification/toastification.dart';
import 'package:video_player/video_player.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../protected_video/playback/offline_range_server.dart';
import '../../protected_video/services/offline_download_manager.dart';
import '../../protected_video/services/protected_video_error_message.dart';
import 'course_duration_format.dart';
import 'widgets/course_video_player_controls.dart';

class CourseVideoPlayerParam {
  const CourseVideoPlayerParam({
    required this.title,
    required this.lessonLabel,
    this.videoUrl,
    this.offlineDownloadId,
    this.protectedVideoId,
    this.signedUrlExpiresAt,
    this.startAt = Duration.zero,
  }) : assert(videoUrl != null || offlineDownloadId != null);

  final String title;
  final String lessonLabel;
  final String? videoUrl;
  final String? offlineDownloadId;
  final int? protectedVideoId;
  final DateTime? signedUrlExpiresAt;
  final Duration startAt;
}

@AutoRoutePage(path: '/course-video-player')
class CourseVideoPlayerScreen extends StatefulWidget {
  const CourseVideoPlayerScreen({super.key, this.param});

  final CourseVideoPlayerParam? param;

  @override
  State<CourseVideoPlayerScreen> createState() =>
      _CourseVideoPlayerScreenState();
}

class _CourseVideoPlayerScreenState extends State<CourseVideoPlayerScreen> {
  static const _speeds = <double>[1, 1.25, 1.5, 2];

  VideoPlayerController? _controller;
  OfflinePlaybackSession? _offlineSession;
  bool _controlsVisible = true;
  bool _initialized = false;
  bool _hasError = false;
  int _speedIndex = 0;
  Timer? _hideTimer;
  bool _isLandscape = false;
  String? _errorMessage;
  DateTime? _onlineExpiresAt;
  bool _refreshingSignedUrl = false;
  DateTime? _nextSignedRefreshAttempt;

  CourseVideoPlayerParam get _param =>
      widget.param ??
      const CourseVideoPlayerParam(
        title: '',
        lessonLabel: '',
        videoUrl: MockFallback.videoUrl,
      );

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    unawaited(_initPlayer());
  }

  Future<void> _initPlayer() async {
    try {
      _onlineExpiresAt = _param.signedUrlExpiresAt;
      Uri mediaUri;
      final offlineId = _param.offlineDownloadId;
      if (offlineId != null) {
        _offlineSession = await getIt<OfflineDownloadManager>()
            .openOfflinePlayback(offlineId);
        mediaUri = _offlineSession!.uri;
      } else {
        mediaUri = Uri.parse(_param.videoUrl!);
      }

      final controller = VideoPlayerController.networkUrl(
        mediaUri,
        httpHeaders: _offlineSession?.headers ?? const <String, String>{},
      );
      _controller = controller;
      await controller.initialize();
      if (_param.startAt > Duration.zero &&
          _param.startAt < controller.value.duration) {
        await controller.seekTo(_param.startAt);
      }
      controller.addListener(_onTick);
      if (!mounted) return;
      setState(() {
        _initialized = true;
        _hasError = false;
      });
      await controller.play();
      _scheduleHide();
    } catch (error) {
      await _offlineSession?.close();
      _offlineSession = null;
      if (!mounted) return;
      setState(() {
        _errorMessage = protectedVideoErrorMessage(error);
        _hasError = true;
        _initialized = false;
      });
    }
  }

  void _onTick() {
    final controller = _controller;
    final expired = _onlineExpiresAt != null &&
        !getIt<OfflineDownloadManager>()
            .serverClock
            .now()
            .isBefore(_onlineExpiresAt!);
    if ((controller?.value.hasError == true ||
            (expired && controller?.value.isBuffering == true)) &&
        _param.protectedVideoId != null &&
        !_refreshingSignedUrl &&
        (_nextSignedRefreshAttempt == null ||
            !DateTime.now().toUtc().isBefore(_nextSignedRefreshAttempt!))) {
      unawaited(_refreshSignedSession());
    }
    if (mounted) setState(() {});
  }

  Future<void> _refreshSignedSession() async {
    final videoId = _param.protectedVideoId;
    if (videoId == null || _refreshingSignedUrl) return;
    _refreshingSignedUrl = true;
    final previous = _controller;
    final resumeAt = previous?.value.position ?? Duration.zero;
    try {
      final session = await getIt<OfflineDownloadManager>()
          .createOnlineSession(videoId);
      final next = VideoPlayerController.networkUrl(session.playbackUrl);
      await next.initialize();
      if (resumeAt > Duration.zero && resumeAt < next.value.duration) {
        await next.seekTo(resumeAt);
      }
      next.addListener(_onTick);
      if (previous != null) {
        await previous.pause();
        previous.removeListener(_onTick);
        await previous.dispose();
      }
      _controller = next;
      _onlineExpiresAt = session.expiresAt;
      _nextSignedRefreshAttempt = null;
      if (mounted) {
        setState(() {
          _initialized = true;
          _hasError = false;
          _errorMessage = null;
        });
      }
      await next.play();
      _scheduleHide();
    } catch (error) {
      _nextSignedRefreshAttempt =
          DateTime.now().toUtc().add(const Duration(seconds: 10));
      if (mounted) {
        setState(() {
          _hasError = true;
          _errorMessage = protectedVideoErrorMessage(error);
        });
      }
    } finally {
      _refreshingSignedUrl = false;
    }
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    final playing = _controller?.value.isPlaying ?? false;
    if (!playing || !_controlsVisible) return;
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      if (_controller?.value.isPlaying ?? false) {
        setState(() => _controlsVisible = false);
      }
    });
  }

  void _toggleControls() {
    setState(() => _controlsVisible = !_controlsVisible);
    if (_controlsVisible) _scheduleHide();
  }

  Future<void> _togglePlay() async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    if (controller.value.isPlaying) {
      await controller.pause();
      _hideTimer?.cancel();
      setState(() => _controlsVisible = true);
    } else {
      await controller.play();
      _scheduleHide();
    }
  }

  Future<void> _seekBy(Duration delta) async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    final position = controller.value.position + delta;
    final duration = controller.value.duration;
    final target = position < Duration.zero
        ? Duration.zero
        : (position > duration ? duration : position);
    await controller.seekTo(target);
    _scheduleHide();
  }

  Future<void> _seekTo(Duration position) async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    await controller.seekTo(position);
    _scheduleHide();
  }

  void _cycleSpeed() {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    setState(() => _speedIndex = (_speedIndex + 1) % _speeds.length);
    controller.setPlaybackSpeed(_speeds[_speedIndex]);
    _scheduleHide();
  }

  Future<void> _toggleOrientation() async {
    if (_isLandscape) {
      await SystemChrome.setPreferredOrientations(const <DeviceOrientation>[
        DeviceOrientation.portraitUp,
      ]);
      setState(() => _isLandscape = false);
    } else {
      await SystemChrome.setPreferredOrientations(const <DeviceOrientation>[
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      setState(() => _isLandscape = true);
    }
    _scheduleHide();
  }

  void _stubAction(String messageKey) {
    AppToast.showToast(
      context: context,
      message: messageKey.tr(),
      type: ToastificationType.info,
    );
    _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller?.removeListener(_onTick);
    _controller?.dispose();
    final offlineSession = _offlineSession;
    if (offlineSession != null) unawaited(offlineSession.close());
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const <DeviceOrientation>[
      DeviceOrientation.portraitUp,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final controller = _controller;
    final value = controller?.value;
    final playing = value?.isPlaying ?? false;
    final position = value?.position ?? Duration.zero;
    final duration = value?.duration ?? Duration.zero;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggleControls,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_initialized && controller != null)
              Center(
                child: AspectRatio(
                  aspectRatio: controller.value.aspectRatio == 0
                      ? 16 / 9
                      : controller.value.aspectRatio,
                  child: VideoPlayer(controller),
                ),
              )
            else if (_hasError)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    _errorMessage ?? 'courses.player_error'.tr(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              )
            else
              Center(
                child: CircularProgressIndicator(color: colors.primary),
              ),
            AnimatedOpacity(
              opacity: _controlsVisible ? 1 : 0,
              duration: const Duration(milliseconds: 250),
              child: IgnorePointer(
                ignoring: !_controlsVisible,
                child: CourseVideoPlayerControls(
                  lessonLabel: _param.lessonLabel.isEmpty
                      ? 'courses.player_lesson'.tr()
                      : _param.lessonLabel,
                  title: _param.title.isEmpty
                      ? 'courses.details_title'.tr()
                      : _param.title,
                  isPlaying: playing,
                  position: position,
                  duration: duration,
                  speedLabel: '${_speeds[_speedIndex]}x',
                  positionLabel:
                      '${formatCourseDuration(position)} / ${formatCourseDuration(duration)}',
                  onBack: () => Navigator.of(context).maybePop(),
                  onSettings: () => _stubAction('courses.player_settings_soon'),
                  onReplay10: () => _seekBy(const Duration(seconds: -10)),
                  onForward10: () => _seekBy(const Duration(seconds: 10)),
                  onPlayPause: _togglePlay,
                  onSeek: _seekTo,
                  onSpeed: _cycleSpeed,
                  onCaptions: () => _stubAction('courses.player_cc_soon'),
                  onDownload: () => _stubAction('courses.download_started'),
                  onRotate: _toggleOrientation,
                  onFullscreen: _toggleOrientation,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

abstract final class MockFallback {
  static const videoUrl =
      'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';
}
