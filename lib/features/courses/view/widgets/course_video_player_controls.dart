import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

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
    required this.onSettings,
    required this.onReplay10,
    required this.onForward10,
    required this.onPlayPause,
    required this.onSeek,
    required this.onSpeed,
    required this.onCaptions,
    required this.onDownload,
    required this.onRotate,
    required this.onFullscreen,
  });

  final String lessonLabel;
  final String title;
  final bool isPlaying;
  final Duration position;
  final Duration duration;
  final String speedLabel;
  final String positionLabel;
  final VoidCallback onBack;
  final VoidCallback onSettings;
  final VoidCallback onReplay10;
  final VoidCallback onForward10;
  final VoidCallback onPlayPause;
  final ValueChanged<Duration> onSeek;
  final VoidCallback onSpeed;
  final VoidCallback onCaptions;
  final VoidCallback onDownload;
  final VoidCallback onRotate;
  final VoidCallback onFullscreen;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final progress = duration.inMilliseconds == 0
        ? 0.0
        : (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xCC000000),
            Colors.transparent,
            Colors.transparent,
            Color(0xCC000000),
          ],
          stops: [0, 0.25, 0.75, 1],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Row(
                children: [
                  _CircleIconButton(
                    icon: Icons.arrow_forward,
                    onTap: onBack,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          lessonLabel,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: colors.primary.withValues(alpha: 0.9),
                                fontSize: 13,
                              ),
                        ),
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ],
                    ),
                  ),
                  _CircleIconButton(
                    icon: Icons.settings_outlined,
                    onTap: onSettings,
                  ),
                ],
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: onReplay10,
                    iconSize: 40,
                    color: Colors.white.withValues(alpha: 0.85),
                    icon: const Icon(Icons.replay_10),
                  ),
                  const SizedBox(width: 24),
                  Material(
                    color: colors.primary,
                    shape: const CircleBorder(),
                    elevation: 8,
                    shadowColor: colors.brandGold.withValues(alpha: 0.5),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: onPlayPause,
                      child: SizedBox(
                        width: 88,
                        height: 88,
                        child: Icon(
                          isPlaying ? Icons.pause : Icons.play_arrow_rounded,
                          color: colors.brandDark,
                          size: 52,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  IconButton(
                    onPressed: onForward10,
                    iconSize: 40,
                    color: Colors.white.withValues(alpha: 0.85),
                    icon: const Icon(Icons.forward_10),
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
                      onChanged: (v) {
                        final ms = (duration.inMilliseconds * v).round();
                        onSeek(Duration(milliseconds: ms));
                      },
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      positionLabel,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: Colors.white70,
                          ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _SpeedChip(label: speedLabel, onTap: onSpeed),
                      const SizedBox(width: 16),
                      IconButton(
                        onPressed: onCaptions,
                        color: Colors.white70,
                        icon: const Icon(Icons.closed_caption_outlined),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: onDownload,
                        color: Colors.white70,
                        icon: const Icon(Icons.download_outlined),
                      ),
                      IconButton(
                        onPressed: onRotate,
                        color: Colors.white70,
                        icon: const Icon(Icons.screen_rotation_outlined),
                      ),
                      IconButton(
                        onPressed: onFullscreen,
                        color: Colors.white70,
                        icon: const Icon(Icons.fullscreen),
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

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({required this.icon, required this.onTap});

  final IconData icon;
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
        child: SizedBox(
          width: 48,
          height: 48,
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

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
