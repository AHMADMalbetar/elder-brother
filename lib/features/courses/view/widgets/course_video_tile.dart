import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/course_details_model.dart';
import '../course_duration_format.dart';

class CourseVideoTile extends StatelessWidget {
  const CourseVideoTile({
    super.key,
    required this.video,
    required this.onTap,
    this.onDownload,
    this.isDownloaded = false,
    this.isDownloading = false,
    this.isDownloadBusy = false,
    this.downloadStatusLabel,
  });

  final CourseVideoModel video;
  final VoidCallback onTap;
  final VoidCallback? onDownload;
  final bool isDownloaded;
  final bool isDownloading;
  final bool isDownloadBusy;
  final String? downloadStatusLabel;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locked = video.isLocked;
    final duration = Duration(seconds: video.durationSeconds);
    final watchProgress = (video.progressPercentage / 100).clamp(0.0, 1.0);

    final card = AppPressable(
      enabled: !locked,
      child: Material(
        color: colors.surfaceLight.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(AppTheme.radiusButton),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusButton),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              border: Border.all(
                color: colors.goldBorder30.withValues(alpha: 0.67),
              ),
            ),
            child: Row(
              children: [
                _Thumbnail(video: video),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        video.title ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (locked)
                        Text(
                          'courses.subscribe_to_watch'.tr(),
                          style: textTheme.labelLarge?.copyWith(
                            color: colors.error,
                          ),
                        )
                      else ...[
                        Row(
                          children: [
                            Icon(
                              Icons.schedule,
                              size: 14,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'courses.duration_minutes'.tr(
                                args: [formatCourseDuration(duration)],
                              ),
                              style: textTheme.labelLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                        if (video.watchedSeconds > 0) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                '${formatCourseDuration(Duration(seconds: video.watchedSeconds))} / ${formatCourseDuration(duration)}',
                                style: textTheme.labelLarge?.copyWith(
                                  color: colors.primary,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TweenAnimationBuilder<double>(
                                  tween: Tween<double>(
                                    begin: 0,
                                    end: watchProgress.toDouble(),
                                  ),
                                  duration: AppMotion.duration(
                                    context,
                                    AppMotion.standard,
                                  ),
                                  curve: AppMotion.enterCurve,
                                  builder: (context, value, _) => ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: value,
                                      minHeight: 4,
                                      backgroundColor:
                                          colors.surfaceContainerHighest,
                                      color: colors.primary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                        if (downloadStatusLabel != null) ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                isDownloaded
                                    ? Icons.offline_pin_outlined
                                    : Icons.downloading_outlined,
                                size: 14,
                                color: colors.primary,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  downloadStatusLabel!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.labelLarge?.copyWith(
                                    color: colors.primary,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (locked)
                  Icon(Icons.lock_outline, color: colors.onSurfaceVariant)
                else if (!isDownloaded && video.isDownloadable)
                  IconButton(
                    onPressed: isDownloading || isDownloadBusy
                        ? null
                        : onDownload,
                    style: IconButton.styleFrom(
                      side: BorderSide(color: colors.goldBorder30),
                      foregroundColor: colors.primary,
                    ),
                    icon: AnimatedSwitcher(
                      duration: AppMotion.duration(context, AppMotion.micro),
                      child: isDownloadBusy
                          ? SizedBox(
                              key: const ValueKey('video-download-busy'),
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.primary,
                              ),
                            )
                          : Icon(
                              isDownloading
                                  ? Icons.downloading_outlined
                                  : Icons.download_outlined,
                              key: ValueKey(isDownloading),
                            ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );

    if (locked) {
      return Opacity(opacity: 0.6, child: card);
    }
    return card;
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.video});

  final CourseVideoModel video;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final url = video.thumbnailUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      child: SizedBox(
        width: 96,
        height: 96,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (video.isLocked)
              ColoredBox(
                color: colors.surfaceContainerHighest,
                child: Icon(
                  Icons.lock_outline,
                  color: colors.onSurfaceVariant,
                  size: 32,
                ),
              )
            else if (url != null && url.isNotEmpty)
              Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => ColoredBox(
                  color: colors.surfaceContainer,
                  child: Icon(
                    Icons.play_circle_outline,
                    color: colors.brandGold,
                  ),
                ),
              )
            else
              ColoredBox(
                color: colors.surfaceContainer,
                child: Icon(Icons.play_circle_outline, color: colors.brandGold),
              ),
            if (!video.isLocked)
              ColoredBox(
                color: Colors.black.withValues(alpha: 0.35),
                child: const Icon(
                  Icons.play_circle_outline,
                  color: Colors.white,
                  size: 28,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
