import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toastification/toastification.dart';
import 'package:video_player/video_player.dart';

import '../../../core/theme/app_colors.dart';
import 'course_duration_format.dart';
import 'widgets/course_video_player_controls.dart';

class CourseVideoPlayerParam {
  const CourseVideoPlayerParam({
    required this.title,
    required this.lessonLabel,
    required this.videoUrl,
    this.startAt = Duration.zero,
  });

  final String title;
  final String lessonLabel;
  final String videoUrl;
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
  static const _speeds = [1.0, 1.25, 1.5, 2.0];

  VideoPlayerController? _controller;
  bool _controlsVisible = true;
  bool _initialized = false;
  bool _hasError = false;
  int _speedIndex = 0;
  Timer? _hideTimer;
  bool _isLandscape = false;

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
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(_param.videoUrl),
    );
    _controller = controller;
    try {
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
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _initialized = false;
      });
    }
  }

  void _onTick() {
    if (mounted) setState(() {});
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
    setState(() {
      _speedIndex = (_speedIndex + 1) % _speeds.length;
    });
    controller.setPlaybackSpeed(_speeds[_speedIndex]);
    _scheduleHide();
  }

  Future<void> _toggleOrientation() async {
    if (_isLandscape) {
      await SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.portraitUp,
      ]);
      setState(() => _isLandscape = false);
    } else {
      await SystemChrome.setPreferredOrientations(const [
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
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations(const [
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
                    'courses.player_error'.tr(),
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
