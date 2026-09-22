import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'course_video_aspect_mode.dart';

class CourseVideoPlayerControls extends StatelessWidget {
  const CourseVideoPlayerControls({
    super.key,
    required this.lessonLabel,
    required this.title,
    required this.isPlaying,
    required this.position,
    required this.duration,
    required this.speedLabel,
    required this.positionLabel,
    required this.onBack,
    required this.onReplay10,
    required this.onForward10,
    required this.onPlayPause,
    required this.onSeek,
    required this.onSpeed,
    required this.onDownload,
    this.onOrientation,
    this.onAspect,
    this.onResetZoom,
    // Kept as optional compatibility aliases for callers that have not yet
    // migrated to the consolidated orientation action.
    this.onRotate,
    this.onFullscreen,
    this.aspectMode = CourseVideoAspectMode.original,
    this.aspectModeLabel,
    this.zoomScale = 1,
    this.showDownloadAction = true,
    this.isDownloading = false,
    this.isDownloadBusy = false,
  });

  final String lessonLabel;
  final String title;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final String speedLabel;
  final String positionLabel;
  final VoidCallback onBack;
  final VoidCallback onReplay10;
  final VoidCallback onForward10;
  final VoidCallback onPlayPause;
  final ValueChanged<Duration> onSeek;
  final VoidCallback onSpeed;
  final VoidCallback onDownload;
  final VoidCallback? onOrientation;
  final VoidCallback? onAspect;
  final VoidCallback? onResetZoom;
  @Deprecated('Use onOrientation')
  final VoidCallback? onRotate;
  @Deprecated('Use onOrientation')
  final VoidCallback? onFullscreen;
  final CourseVideoAspectMode aspectMode;
  final String? aspectModeLabel;
  final double zoomScale;
  final bool showDownloadAction;
  final bool isDownloading;
  final bool isDownloadBusy;

  VoidCallback? get _orientationAction =>
      onOrientation ?? onRotate ?? onFullscreen;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final progress = duration.inMilliseconds == 0
        ? 0.0
        : (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);
    final orientationAction = _orientationAction;
    final showZoomReset = zoomScale > 1.01 && onResetZoom != null;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xD9000000),
            Color(0x33000000),
            Colors.transparent,
            Color(0xE6000000),
          ],
          stops: [0, 0.2, 0.58, 1],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
          child: Column(
            children: [
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Tooltip(
                    message: MaterialLocalizations.of(
                      context,
                    ).backButtonTooltip,
                    child: _CircleIconButton(onTap: onBack),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          lessonLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: colors.primary.withValues(alpha: 0.9),
                                fontSize: 13,
                              ),
                        ),
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 60),
                ],
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ActionIconButton(
                    tooltip: 'Replay 10 seconds',
                    onTap: onReplay10,
                    icon: Icons.replay_10,
                  ),
                  const SizedBox(width: 18),
                  Material(
                    color: colors.primary,
                    shape: const CircleBorder(),
                    elevation: 8,
                    shadowColor: colors.brandGold.withValues(alpha: 0.5),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onPlayPause,
                      child: SizedBox(
                        width: 76,
                        height: 76,
                        child: Icon(
                          isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                          color: colors.brandDark,
                          size: 46,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  _ActionIconButton(
                    tooltip: 'Forward 10 seconds',
                    onTap: onForward10,
                    icon: Icons.forward_10,
                  ),
                ],
              ),
              const Spacer(),
              Column(
                children: [
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 4,
                      activeTrackColor: colors.primary,
                      inactiveTrackColor: Colors.white24,
                      thumbColor: colors.primary,
                      overlayColor: colors.primary.withValues(alpha: 0.2),
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 8,
                      ),
                    ),
                    child: Slider(
                      value: progress,
                      onChanged: (value) {
                        final ms = (duration.inMilliseconds * value).round();
                        onSeek(Duration(milliseconds: ms));
                      },
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      positionLabel,
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(color: Colors.white70),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    textDirection: TextDirection.ltr,
                    children: [
                      _SpeedChip(label: speedLabel, onTap: onSpeed),
                      const SizedBox(width: 8),
                      if (onAspect != null)
                        _AspectControlButton(
                          tooltip: aspectModeLabel ?? 'Aspect ratio',
                          label: aspectModeLabel ?? 'Original',
                          onTap: onAspect!,
                        ),
                      if (showZoomReset)
                        _ZoomResetButton(
                          zoomScale: zoomScale,
                          onTap: onResetZoom!,
                        ),
                      const Spacer(),
                      if (showDownloadAction)
                        _DownloadIconButton(
                          isBusy: isDownloadBusy,
                          isDownloading: isDownloading,
                          onTap: onDownload,
                        ),
                      if (orientationAction != null)
                        _SmallControlButton(
                          tooltip: 'Rotate screen',
                          icon: Icons.screen_rotation_outlined,
                          onTap: orientationAction,
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PlaybackSpeedSlider extends StatelessWidget {
  const PlaybackSpeedSlider({
    super.key,
    required this.speed,
    required this.onChanged,
  });

  final double speed;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final normalizedSpeed = normalizePlaybackSpeed(speed);

    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        activeTrackColor: colors.primary,
        inactiveTrackColor: Colors.white24,
        thumbColor: colors.primary,
        overlayColor: colors.primary.withValues(alpha: 0.2),
        valueIndicatorColor: colors.primary,
        valueIndicatorTextStyle: TextStyle(color: colors.brandDark),
      ),
      child: Slider(
        min: minPlaybackSpeed,
        max: maxPlaybackSpeed,
        divisions: playbackSpeedDivisions,
        value: normalizedSpeed,
        label: formatPlaybackSpeed(normalizedSpeed),
        onChanged: (value) => onChanged(normalizePlaybackSpeed(value)),
      ),
    );
  }
}

class _DownloadIconButton extends StatelessWidget {
  const _DownloadIconButton({
    required this.isBusy,
    required this.isDownloading,
    required this.onTap,
  });

  final bool isBusy;
  final bool isDownloading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Download video',
      child: IconButton(
        onPressed: isBusy || isDownloading ? null : onTap,
        color: Colors.white70,
        icon: isBusy
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white70,
                ),
              )
            : Icon(
                isDownloading
                    ? Icons.downloading_outlined
                    : Icons.download_outlined,
              ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.4),
      shape: CircleBorder(
        side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: const SizedBox(
          width: 46,
          height: 46,
          child: Icon(Icons.arrow_forward, color: Colors.white),
        ),
      ),
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  const _ActionIconButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: IconButton(
        onPressed: onTap,
        iconSize: 38,
        color: Colors.white.withValues(alpha: 0.88),
        icon: Icon(icon),
      ),
    );
  }
}

class _SmallControlButton extends StatelessWidget {
  const _SmallControlButton({
    required this.tooltip,
    required this.icon,
    required this.onTap,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: IconButton(
        onPressed: onTap,
        color: Colors.white70,
        icon: Icon(icon),
      ),
    );
  }
}

class _AspectControlButton extends StatelessWidget {
  const _AspectControlButton({
    required this.tooltip,
    required this.label,
    required this.onTap,
  });

  final String tooltip;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.aspect_ratio_outlined, color: Colors.white70),
                const SizedBox(width: 4),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 74),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ZoomResetButton extends StatelessWidget {
  const _ZoomResetButton({required this.zoomScale, required this.onTap});

  final double zoomScale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Tooltip(
      message: 'Reset zoom',
      child: Material(
        color: colors.primary.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
            child: Text(
              '${zoomScale.toStringAsFixed(1)}x',
              style: TextStyle(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const double minPlaybackSpeed = 0.5;
const double maxPlaybackSpeed = 3.0;
const double playbackSpeedStep = 0.1;
const int playbackSpeedDivisions = 25;

List<double> playbackSpeedValues() => List<double>.generate(
  playbackSpeedDivisions + 1,
  (index) => minPlaybackSpeed + index * playbackSpeedStep,
);

double normalizePlaybackSpeed(double speed) {
  final clamped = speed.clamp(minPlaybackSpeed, maxPlaybackSpeed).toDouble();
  final rounded = (clamped * 10).round() / 10;
  return rounded.clamp(minPlaybackSpeed, maxPlaybackSpeed).toDouble();
}

String formatPlaybackSpeed(double speed) =>
    '${normalizePlaybackSpeed(speed).toStringAsFixed(1)}x';

class _SpeedChip extends StatelessWidget {
  const _SpeedChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Material(
      color: Colors.white.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(
            label,
            style: TextStyle(
              color: colors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
