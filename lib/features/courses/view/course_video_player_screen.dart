import 'dart:async';
import 'dart:io';

import 'package:better_player/better_player.dart';
import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/security/screen_security_service.dart';
import '../../../core/security/sensitive_content_guard.dart';
import '../../../core/theme/app_colors.dart';
import '../../downloads/data/download_error_sanitizer.dart';
import '../../downloads/data/models/downloaded_media_record.dart';
import '../../downloads/data/services/download_queue_service.dart';
import '../../downloads/data/services/offline_video_playback_service.dart';
import '../../downloads/data/source/downloads_local_data_source.dart';
import '../data/models/course_details_model.dart';
import '../data/video_focus_mode_service.dart';
import '../data/video_stream_playback_policy.dart';
import '../domain/usecases/get_playback_url_use_case.dart';
import 'course_duration_format.dart';
import 'manager/bloc/courses_bloc.dart';
import 'widgets/course_video_aspect_mode.dart';
import 'widgets/course_video_player_controls.dart';

class CourseVideoPlayerParam {
  const CourseVideoPlayerParam({
    required this.title,
    required this.lessonLabel,
    required this.videoUrl,
    this.videoId,
    this.courseId,
    this.courseTitle,
    this.video,
    this.startAt = Duration.zero,
    this.isLocal = false,
    this.expiresAt,
    this.showDownloadAction = true,
    this.deleteLocalFileOnDispose = false,
  });

  final String title;
  final String lessonLabel;
  final String videoUrl;
  final int? videoId;
  final int? courseId;
  final String? courseTitle;
  final CourseVideoModel? video;
  final Duration startAt;
  final bool isLocal;
  final DateTime? expiresAt;
  final bool showDownloadAction;
  final bool deleteLocalFileOnDispose;

  CourseVideoPlayerParam copyWith({
    String? videoUrl,
    Duration? startAt,
    DateTime? expiresAt,
  }) {
    return CourseVideoPlayerParam(
      title: title,
      lessonLabel: lessonLabel,
      videoUrl: videoUrl ?? this.videoUrl,
      videoId: videoId,
      courseId: courseId,
      courseTitle: courseTitle,
      video: video,
      startAt: startAt ?? this.startAt,
      isLocal: isLocal,
      expiresAt: expiresAt ?? this.expiresAt,
      showDownloadAction: showDownloadAction,
      deleteLocalFileOnDispose: deleteLocalFileOnDispose,
    );
  }
}

@AutoRoutePage(path: '/course-video-player')
class CourseVideoPlayerScreen extends StatelessWidget {
  const CourseVideoPlayerScreen({super.key, this.param});

  final CourseVideoPlayerParam? param;

  @override
  Widget build(BuildContext context) {
    return SensitiveContentGuard(
      child: _CourseVideoPlayerContent(param: param),
    );
  }
}

class _CourseVideoPlayerContent extends StatefulWidget {
  const _CourseVideoPlayerContent({this.param});

  final CourseVideoPlayerParam? param;

  @override
  State<_CourseVideoPlayerContent> createState() =>
      _CourseVideoPlayerScreenState();
}

class _CourseVideoPlayerScreenState extends State<_CourseVideoPlayerContent> {
  late CourseVideoPlayerParam _currentParam;
  final VideoFocusModeService _focusModeService = VideoFocusModeService();
  final VideoStreamPlaybackPolicy _streamPolicy = VideoStreamPlaybackPolicy();
  final TransformationController _zoomController = TransformationController();
  late final ScreenSecurityService _screenSecurityService;

  BetterPlayerController? _controller;
  CoursesBloc? _coursesBloc;
  GetPlaybackUrlUseCase? _getPlaybackUrlUseCase;
  DownloadQueueService? _downloadQueueService;
  DownloadsLocalDataSource? _downloadsLocalDataSource;
  StreamSubscription<List<DownloadedMediaRecord>>? _downloadSubscription;
  DownloadedMediaRecord? _downloadRecord;

  bool _controlsVisible = true;
  bool _initialized = false;
  bool _hasError = false;
  bool _isBuffering = false;
  bool _isPlaying = false;
  bool _handlingPlaybackFailure = false;
  bool _proactiveRefreshAttempted = false;
  bool _downloadBusy = false;
  bool _completionReported = false;
  bool _zoomInteractionActive = false;
  double _playbackSpeed = 1.0;
  double _zoomScale = 1.0;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  String _errorMessageKey = 'courses.player_error';
  Timer? _hideTimer;
  Timer? _progressTimer;
  bool _isLandscape = false;
  CourseVideoAspectMode _aspectMode = CourseVideoAspectMode.original;
  Size? _lastViewportSize;

  CourseVideoPlayerParam get _param => _currentParam;
  CourseVideoModel? get _downloadVideo => _param.video;

  bool get _hasDownloadContext =>
      !_param.isLocal &&
      _param.showDownloadAction &&
      _param.courseId != null &&
      _downloadVideo != null;

  bool get _isDownloadActive {
    final status = _downloadRecord?.status;
    return status == DownloadStatus.queued ||
        status == DownloadStatus.running ||
        status == DownloadStatus.paused ||
        status == DownloadStatus.encrypting;
  }

  bool get _isDownloaded => _downloadRecord?.status == DownloadStatus.completed;

  bool get _shouldShowDownloadAction {
    final video = _downloadVideo;
    return _hasDownloadContext &&
        video != null &&
        video.isDownloadable &&
        !video.isLocked &&
        !_isDownloaded;
  }

  @override
  void initState() {
    super.initState();
    _currentParam =
        widget.param ??
        const CourseVideoPlayerParam(title: '', lessonLabel: '', videoUrl: '');
    _screenSecurityService = getIt<ScreenSecurityService>();
    _screenSecurityService.captureActive.addListener(
      _handleScreenCaptureChanged,
    );
    if (_param.videoId != null) {
      _coursesBloc = getIt<CoursesBloc>();
      if (!_param.isLocal) {
        _getPlaybackUrlUseCase = getIt<GetPlaybackUrlUseCase>();
      }
    }
    if (_hasDownloadContext) {
      _downloadQueueService = getIt<DownloadQueueService>();
      _downloadsLocalDataSource = getIt<DownloadsLocalDataSource>();
      _watchDownloadRecord();
    }
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    unawaited(_focusModeService.enter());
    unawaited(_initPlayer());
  }

  @override
  void didUpdateWidget(covariant _CourseVideoPlayerContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldIdentity = _mediaIdentity(oldWidget.param);
    final newIdentity = _mediaIdentity(widget.param);
    if (oldIdentity != newIdentity) {
      _resetZoom();
      final nextParam = widget.param;
      if (nextParam != null) {
        _currentParam = nextParam;
        _proactiveRefreshAttempted = false;
        unawaited(_replacePlayerForUpdatedParam());
      }
    }
  }

  String _mediaIdentity(CourseVideoPlayerParam? param) =>
      param?.videoId?.toString() ?? param?.videoUrl ?? '';

  void _handleScreenCaptureChanged() {
    if (!_screenSecurityService.captureActive.value) return;
    unawaited(_controller?.pause());
  }

  Future<void> _replacePlayerForUpdatedParam() async {
    final oldController = _controller;
    _controller = null;
    _initialized = false;
    _isPlaying = false;
    _isBuffering = true;
    oldController?.dispose();
    if (mounted) setState(() {});
    await _initPlayer();
  }

  Future<void> _initPlayer() async {
    if (_param.videoUrl.isEmpty) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _initialized = false;
      });
      return;
    }
    if (!_param.isLocal &&
        !_proactiveRefreshAttempted &&
        shouldRefreshSignedVideoUrl(_param.expiresAt)) {
      _proactiveRefreshAttempted = true;
      final refreshed = await _refreshPlaybackUrl(_param.startAt);
      if (!mounted) return;
      if (refreshed) {
        await _initPlayer();
        return;
      }
    }

    final dataSource = _param.isLocal
        ? BetterPlayerDataSource.file(_param.videoUrl)
        : BetterPlayerDataSource.network(
            _param.videoUrl,
            // Protected course streams must never be persisted by Better
            // Player. The download service remains the only offline path.
            cacheConfiguration: const BetterPlayerCacheConfiguration(
              useCache: false,
            ),
          );
    final betterPlayerController = BetterPlayerController(
      BetterPlayerConfiguration(
        autoPlay: true,
        startAt: _param.startAt,
        aspectRatio: 16 / 9,
        fit: BoxFit.contain,
        eventListener: _onPlayerEvent,
        controlsConfiguration: const BetterPlayerControlsConfiguration(
          showControls: false,
          showControlsOnInitialize: false,
          enableFullscreen: false,
          enableOverflowMenu: false,
          enablePlaybackSpeed: false,
          enableSubtitles: false,
          enableQualities: false,
          enablePip: false,
        ),
      ),
      betterPlayerDataSource: dataSource,
    );
    _controller = betterPlayerController;
    _initialized = false;
    _hasError = false;
    _isBuffering = true;
    _position = _param.startAt;
    _duration = Duration.zero;
    _completionReported = false;
    if (mounted) setState(() {});
  }

  Future<bool> _refreshPlaybackUrl(Duration startAt) async {
    final videoId = _param.videoId;
    final useCase = _getPlaybackUrlUseCase;
    if (videoId == null || useCase == null) return false;

    final result = await useCase(
      GetPlaybackUrlParams(videoId: videoId, resume: false),
    );
    return result.fold((_) => false, (playback) {
      final streamUrl = playback.streamUrl;
      if (streamUrl == null || streamUrl.isEmpty || playback.isHls) {
        return false;
      }
      _currentParam = _param.copyWith(
        videoUrl: streamUrl,
        startAt: startAt,
        expiresAt: playback.expiresAt,
      );
      return true;
    });
  }

  Future<void> _handlePlaybackFailure() async {
    if (_handlingPlaybackFailure) return;
    _handlingPlaybackFailure = true;
    final failedParam = _param;
    final resumePosition = _resumePosition();

    _hideTimer?.cancel();
    _progressTimer?.cancel();
    _progressTimer = null;
    final failedController = _controller;
    _controller = null;
    _initialized = false;
    _isPlaying = false;
    _isBuffering = false;
    failedController?.dispose();
    if (mounted) setState(() {});

    if (!mounted) {
      _handlingPlaybackFailure = false;
      return;
    }

    if (!failedParam.isLocal) {
      final action = await _streamPolicy.actionForFailure(
        streamUrl: failedParam.videoUrl,
        probe: probeSignedVideoStreamStatus,
      );
      if (!mounted) {
        _handlingPlaybackFailure = false;
        return;
      }

      if (action == VideoStreamFailureAction.refreshPlaybackUrl &&
          await _refreshPlaybackUrl(resumePosition)) {
        _handlingPlaybackFailure = false;
        setState(() {
          _hasError = false;
          _initialized = false;
          _isBuffering = true;
        });
        await _initPlayer();
        return;
      }

      _showPlayerError(playerErrorKeyForStreamFailure(action));
      _handlingPlaybackFailure = false;
      return;
    }

    _showPlayerError('downloads.file_invalid');
    _handlingPlaybackFailure = false;
  }

  Duration _resumePosition() {
    final value = _controller?.videoPlayerController?.value;
    if (value != null && value.initialized && value.position > Duration.zero) {
      return value.position;
    }
    return _position > Duration.zero ? _position : _param.startAt;
  }

  void _showPlayerError(String messageKey) {
    if (!mounted) return;
    setState(() {
      _errorMessageKey = messageKey;
      _hasError = true;
      _initialized = false;
      _isBuffering = false;
      _controlsVisible = true;
    });
  }

  void _onPlayerEvent(BetterPlayerEvent event) {
    switch (event.betterPlayerEventType) {
      case BetterPlayerEventType.initialized:
        _initialized = true;
        _hasError = false;
        _isBuffering = false;
        _startProgressTimer();
        unawaited(_applyPlaybackSpeed());
        if (mounted) setState(() {});
      case BetterPlayerEventType.progress:
        final parameters = event.parameters;
        final position = _durationFrom(parameters?['progress']);
        final duration = _durationFrom(parameters?['duration']);
        if (position != null) _position = position;
        if (duration != null && duration > Duration.zero) {
          _duration = duration;
        }
        if (mounted) setState(() {});
      case BetterPlayerEventType.play:
        _isPlaying = true;
        _isBuffering = false;
        if (mounted) {
          setState(() {});
          _scheduleHide();
        }
      case BetterPlayerEventType.pause:
        _isPlaying = false;
        _hideTimer?.cancel();
        _sendProgress();
        if (mounted) {
          setState(() => _controlsVisible = true);
        }
      case BetterPlayerEventType.bufferingStart:
        _isBuffering = true;
        if (mounted) setState(() {});
      case BetterPlayerEventType.bufferingEnd:
        _isBuffering = false;
        if (mounted) setState(() {});
      case BetterPlayerEventType.finished:
        _isPlaying = false;
        _isBuffering = false;
        _hideTimer?.cancel();
        _controlsVisible = true;
        if (!_completionReported) {
          _completionReported = true;
          _sendProgress(complete: true);
        }
        if (mounted) setState(() {});
      case BetterPlayerEventType.exception:
        unawaited(_handlePlaybackFailure());
      case BetterPlayerEventType.setupDataSource:
      case BetterPlayerEventType.bufferingUpdate:
      case BetterPlayerEventType.seekTo:
      case BetterPlayerEventType.setSpeed:
      case BetterPlayerEventType.controlsVisible:
      case BetterPlayerEventType.controlsHiddenStart:
      case BetterPlayerEventType.controlsHiddenEnd:
      case BetterPlayerEventType.openFullscreen:
      case BetterPlayerEventType.hideFullscreen:
      case BetterPlayerEventType.setVolume:
      case BetterPlayerEventType.changedSubtitles:
      case BetterPlayerEventType.changedTrack:
      case BetterPlayerEventType.changedPlayerVisibility:
      case BetterPlayerEventType.changedResolution:
      case BetterPlayerEventType.pipStart:
      case BetterPlayerEventType.pipStop:
      case BetterPlayerEventType.changedPlaylistItem:
        break;
    }
  }

  Duration? _durationFrom(Object? value) {
    if (value is Duration) return value;
    if (value is int) return Duration(milliseconds: value);
    if (value is num) return Duration(milliseconds: value.round());
    return null;
  }

  void _startProgressTimer() {
    _progressTimer ??= Timer.periodic(const Duration(seconds: 20), (_) {
      _sendProgress();
    });
  }

  void _sendProgress({bool complete = false}) {
    final videoId = _param.videoId;
    final bloc = _coursesBloc;
    if (videoId == null || bloc == null) return;
    if (_duration <= Duration.zero) return;
    final position = _position.inSeconds;
    final duration = _duration.inSeconds;
    if (duration <= 0) return;
    if (complete) {
      bloc.add(CompleteVideo(videoId: videoId));
    } else {
      bloc.add(
        SaveProgress(
          videoId: videoId,
          position: position,
          watched: position,
          duration: duration,
        ),
      );
    }
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    if (_zoomInteractionActive || !_isPlaying || !_controlsVisible) return;
    _hideTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted || _zoomInteractionActive) return;
      if (_isPlaying) setState(() => _controlsVisible = false);
    });
  }

  void _toggleControls() {
    if (_zoomInteractionActive) return;
    setState(() => _controlsVisible = !_controlsVisible);
    if (_controlsVisible) _scheduleHide();
  }

  Future<void> _togglePlay() async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    if (_isPlaying) {
      await controller.pause();
    } else {
      await controller.play();
    }
  }

  Future<void> _seekBy(Duration delta) async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    final target = _clampPosition(_position + delta);
    await controller.seekTo(target);
    _position = target;
    if (mounted) setState(() {});
    _scheduleHide();
  }

  Future<void> _seekTo(Duration position) async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    final target = _clampPosition(position);
    await controller.seekTo(target);
    _position = target;
    if (mounted) setState(() {});
    _scheduleHide();
  }

  Duration _clampPosition(Duration value) {
    if (value < Duration.zero) return Duration.zero;
    if (_duration > Duration.zero && value > _duration) return _duration;
    return value;
  }

  void _watchDownloadRecord() {
    final video = _downloadVideo;
    final localDataSource = _downloadsLocalDataSource;
    if (video == null || localDataSource == null) return;

    final key = DownloadsLocalDataSource.videoKey(video.id);
    _downloadSubscription = localDataSource.watchByMediaKeys({key}).listen((
      records,
    ) {
      if (!mounted) return;
      DownloadedMediaRecord? record;
      for (final item in records) {
        if (item.mediaKey == key) {
          record = item;
          break;
        }
      }
      setState(() => _downloadRecord = record);
    });
  }

  Future<void> _downloadVideoForOffline() async {
    final video = _downloadVideo;
    final courseId = _param.courseId;
    final downloadQueue = _downloadQueueService;
    if (!_shouldShowDownloadAction ||
        video == null ||
        courseId == null ||
        downloadQueue == null) {
      return;
    }
    if (_isDownloadActive || _downloadBusy) return;

    if (!downloadQueue.isSupportedPlatform) {
      AppToast.showToast(
        context: context,
        message: 'downloads.unsupported_platform'.tr(),
        type: ToastificationType.warning,
      );
      return;
    }

    setState(() => _downloadBusy = true);
    final record = await downloadQueue.enqueueVideo(
      courseId: courseId,
      courseTitle: _param.courseTitle,
      video: video,
    );
    if (!mounted) return;
    if (record.status == DownloadStatus.failed) {
      final errorMessage = sanitizeDownloadErrorMessage(record.errorMessage);
      AppToast.showToast(
        context: context,
        message: errorMessage == null
            ? 'downloads.status_failed'.tr()
            : errorMessage.startsWith('downloads.')
            ? errorMessage.tr()
            : errorMessage,
        type: ToastificationType.error,
      );
      if (mounted) setState(() => _downloadBusy = false);
      return;
    }
    AppToast.showToast(
      context: context,
      message: 'courses.download_started'.tr(),
      type: ToastificationType.success,
    );
    if (mounted) setState(() => _downloadBusy = false);
  }

  void _setPlaybackSpeed(double speed) {
    final normalizedSpeed = normalizePlaybackSpeed(speed);
    setState(() => _playbackSpeed = normalizedSpeed);
    unawaited(_applyPlaybackSpeed());
  }

  Future<void> _applyPlaybackSpeed() async {
    final controller = _controller;
    if (controller == null || !_initialized) return;
    try {
      if (_playbackSpeed <= 2.0) {
        await controller.setSpeed(_playbackSpeed);
      } else {
        // Better Player 0.2.x's public wrapper caps at 2x, while its native
        // adapter accepts the requested speed. Keep the 3x app contract here.
        await controller.videoPlayerController?.setSpeed(_playbackSpeed);
      }
    } on Object {
      // A platform can reject an unsupported high speed; keep the selected
      // value so it is restored when the source is refreshed.
    }
  }

  Future<void> _showSpeedPicker() async {
    _hideTimer?.cancel();
    setState(() => _controlsVisible = true);
    var sheetSpeed = _playbackSpeed;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.black.withValues(alpha: 0.94),
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      formatPlaybackSpeed(sheetSpeed),
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppColors.of(context).primary,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 12),
                    PlaybackSpeedSlider(
                      speed: sheetSpeed,
                      onChanged: (speed) {
                        setSheetState(() => sheetSpeed = speed);
                        _setPlaybackSpeed(speed);
                      },
                    ),
                    Text(
                      '0.5x – 3.0x',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.white60),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
    if (!mounted) return;
    _scheduleHide();
  }

  Future<void> _showAspectPicker() async {
    _hideTimer?.cancel();
    setState(() => _controlsVisible = true);
    final selectedMode = await showModalBottomSheet<CourseVideoAspectMode>(
      context: context,
      backgroundColor: Colors.black.withValues(alpha: 0.95),
      showDragHandle: true,
      builder: (context) {
        final colors = AppColors.of(context);
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'courses.player_aspect_title'.tr(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...CourseVideoAspectMode.values.map(
                    (mode) => ListTile(
                      leading: Icon(
                        _aspectIcon(mode),
                        color: mode == _aspectMode
                            ? colors.primary
                            : Colors.white70,
                      ),
                      title: Text(
                        mode.labelKey.tr(),
                        style: TextStyle(
                          color: mode == _aspectMode
                              ? colors.primary
                              : Colors.white,
                          fontWeight: mode == _aspectMode
                              ? FontWeight.w700
                              : FontWeight.w400,
                        ),
                      ),
                      trailing: mode == _aspectMode
                          ? Icon(Icons.check, color: colors.primary)
                          : null,
                      onTap: () => Navigator.of(context).pop(mode),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    if (!mounted) return;
    if (selectedMode != null) setState(() => _aspectMode = selectedMode);
    _scheduleHide();
  }

  IconData _aspectIcon(CourseVideoAspectMode mode) => switch (mode) {
    CourseVideoAspectMode.original => Icons.crop_free,
    CourseVideoAspectMode.square => Icons.crop_square,
    CourseVideoAspectMode.portrait => Icons.stay_current_portrait,
    CourseVideoAspectMode.landscape => Icons.stay_current_landscape,
    CourseVideoAspectMode.fullScreen => Icons.fullscreen,
  };

  Future<void> _toggleOrientation() async {
    if (_isLandscape) {
      await SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.portraitUp,
      ]);
      _isLandscape = false;
    } else {
      await SystemChrome.setPreferredOrientations(const [
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      _isLandscape = true;
    }
    if (mounted) setState(() {});
    _scheduleHide();
  }

  double get _sourceAspectRatio {
    final ratio = _controller?.videoPlayerController?.value.aspectRatio ?? 0;
    return ratio > 0 ? ratio : 16 / 9;
  }

  void _onZoomInteractionStart(ScaleStartDetails details) {
    _zoomInteractionActive = true;
    _hideTimer?.cancel();
    if (mounted) setState(() {});
  }

  void _onZoomInteractionUpdate(ScaleUpdateDetails details) {
    final scale = _zoomController.value
        .getMaxScaleOnAxis()
        .clamp(1.0, 5.0)
        .toDouble();
    if ((scale - _zoomScale).abs() > 0.001 && mounted) {
      setState(() => _zoomScale = scale);
    }
  }

  void _onZoomInteractionEnd(ScaleEndDetails details) {
    _zoomInteractionActive = false;
    _clampZoomToViewport(_lastViewportSize);
    if (mounted) setState(() {});
    _scheduleHide();
  }

  void _resetZoom() {
    _zoomController.value = _zoomController.value.clone()..setIdentity();
    _zoomScale = 1;
    _zoomInteractionActive = false;
    if (mounted) setState(() {});
    _scheduleHide();
  }

  void _scheduleViewportClamp(Size viewport) {
    if (_lastViewportSize == viewport) return;
    _lastViewportSize = viewport;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _clampZoomToViewport(viewport);
    });
  }

  void _clampZoomToViewport(Size? viewport) {
    if (viewport == null || viewport.isEmpty) return;
    final current = _zoomController.value;
    final scale = current.getMaxScaleOnAxis().clamp(1.0, 5.0).toDouble();
    if (scale <= 1.0) {
      if (_zoomScale != 1 ||
          current.storage[12] != 0 ||
          current.storage[13] != 0) {
        _zoomController.value = current.clone()..setIdentity();
        _zoomScale = 1;
        if (mounted) setState(() {});
      }
      return;
    }

    final maxX = (viewport.width * (scale - 1)) / 2;
    final maxY = (viewport.height * (scale - 1)) / 2;
    final x = current.storage[12].clamp(-maxX, maxX).toDouble();
    final y = current.storage[13].clamp(-maxY, maxY).toDouble();
    if ((x - current.storage[12]).abs() > 0.01 ||
        (y - current.storage[13]).abs() > 0.01 ||
        (scale - current.getMaxScaleOnAxis()).abs() > 0.001) {
      final next = current.clone()
        ..setEntry(0, 0, scale)
        ..setEntry(1, 1, scale)
        ..setEntry(2, 2, scale)
        ..setTranslationRaw(x, y, 0);
      _zoomController.value = next;
    }
    if ((_zoomScale - scale).abs() > 0.001 && mounted) {
      setState(() => _zoomScale = scale);
    }
  }

  Widget _buildVideoLayer() {
    final controller = _controller;
    if (controller == null) return const SizedBox.expand();
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = Size(constraints.maxWidth, constraints.maxHeight);
        _scheduleViewportClamp(viewport);
        controller.setOverriddenAspectRatio(
          aspectRatioForCourseVideoMode(
            mode: _aspectMode,
            sourceAspectRatio: _sourceAspectRatio,
            viewport: viewport,
          ),
        );
        controller.setOverriddenFit(_aspectMode.fit);

        return ClipRect(
          child: InteractiveViewer(
            key: const ValueKey('course-video-zoom-surface'),
            transformationController: _zoomController,
            minScale: 1,
            maxScale: 5,
            panEnabled: _zoomScale > 1.01,
            scaleEnabled: true,
            boundaryMargin: EdgeInsets.zero,
            clipBehavior: Clip.hardEdge,
            onInteractionStart: _onZoomInteractionStart,
            onInteractionUpdate: _onZoomInteractionUpdate,
            onInteractionEnd: _onZoomInteractionEnd,
            child: SizedBox.expand(child: BetterPlayer(controller: controller)),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _screenSecurityService.captureActive.removeListener(
      _handleScreenCaptureChanged,
    );
    _sendProgress();
    _hideTimer?.cancel();
    _progressTimer?.cancel();
    unawaited(_downloadSubscription?.cancel());
    _controller?.dispose();
    _zoomController.dispose();
    if (_param.deleteLocalFileOnDispose) {
      final path = _param.videoUrl;
      if (getIt.isRegistered<OfflineVideoPlaybackService>()) {
        unawaited(
          getIt<OfflineVideoPlaybackService>().deleteTempPlaybackFile(path),
        );
      } else {
        unawaited(_deleteTempLocalFile(path));
      }
    }
    _coursesBloc?.close();
    unawaited(_focusModeService.exit());
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    // Release the video screen's temporary orientation preference so the next
    // screen (including the PDF reader) can follow the device orientation.
    SystemChrome.setPreferredOrientations(const <DeviceOrientation>[]);
    super.dispose();
  }

  Future<void> _deleteTempLocalFile(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) await file.delete();
    } on Object {
      // Best effort cleanup.
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggleControls,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_controller != null) _buildVideoLayer(),
            if (_hasError)
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    _errorMessageKey.tr(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              )
            else if (_controller == null || !_initialized)
              Center(child: CircularProgressIndicator(color: colors.primary)),
            if (_isBuffering && !_hasError)
              Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.68),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'courses.player_buffering'.tr(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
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
                  isPlaying: _isPlaying,
                  position: _position,
                  duration: _duration,
                  speedLabel: formatPlaybackSpeed(_playbackSpeed),
                  positionLabel:
                      '${formatCourseDuration(_position)} / ${formatCourseDuration(_duration)}',
                  onBack: () => Navigator.of(context).maybePop(),
                  onReplay10: () => _seekBy(const Duration(seconds: -10)),
                  onForward10: () => _seekBy(const Duration(seconds: 10)),
                  onPlayPause: _togglePlay,
                  onSeek: _seekTo,
                  onSpeed: _showSpeedPicker,
                  onDownload: _downloadVideoForOffline,
                  showDownloadAction: _shouldShowDownloadAction,
                  isDownloading: _isDownloadActive,
                  isDownloadBusy: _downloadBusy,
                  onOrientation: _toggleOrientation,
                  onAspect: _showAspectPicker,
                  aspectMode: _aspectMode,
                  aspectModeLabel: _aspectMode.labelKey.tr(),
                  zoomScale: _zoomScale,
                  onResetZoom: _resetZoom,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
