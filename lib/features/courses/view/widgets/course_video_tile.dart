import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/mock_course_details.dart';
import '../course_duration_format.dart';

class CourseVideoTile extends StatelessWidget {
  const CourseVideoTile({
    super.key,
    required this.video,
    required this.onTap,
    required this.onDownload,
    this.downloadProgress,
    this.isDownloaded = false,
  });

  final MockCourseVideo video;
  final VoidCallback onTap;
  final VoidCallback onDownload;
  final double? downloadProgress;
  final bool isDownloaded;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final locked = video.isLocked;
    final downloading = downloadProgress != null;

    final card = Material(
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
                      video.title,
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
                              args: [formatCourseDuration(video.duration)],
                            ),
                            style: textTheme.labelLarge?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      if (downloading) ...[
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: downloadProgress!.clamp(0.0, 1.0).toDouble(),
                          minHeight: 4,
                          backgroundColor: colors.surfaceContainerHighest,
                          color: colors.primary,
                        ),
                      ] else if (video.watchedSeconds > 0) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              '${formatCourseDuration(Duration(seconds: video.watchedSeconds))} / ${formatCourseDuration(video.duration)}',
                              style: textTheme.labelLarge?.copyWith(
                                color: colors.primary,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: video.watchProgress,
                                  minHeight: 4,
                                  backgroundColor:
                                      colors.surfaceContainerHighest,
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
              else if (downloading)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      value: downloadProgress,
                      strokeWidth: 2,
                      color: colors.primary,
                    ),
                  ),
                )
              else
                IconButton(
                  onPressed: isDownloaded ? null : onDownload,
                  style: IconButton.styleFrom(
                    side: BorderSide(color: colors.goldBorder30),
                    foregroundColor: colors.primary,
                  ),
                  icon: Icon(
                    isDownloaded
                        ? Icons.download_done_rounded
                        : Icons.download_outlined,
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    if (locked) return Opacity(opacity: 0.6, child: card);
    return card;
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.video});

  final MockCourseVideo video;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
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
            else
              Image.asset(
                video.thumbnailAsset,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => ColoredBox(
                  color: colors.surfaceContainer,
                  child: Icon(
                    Icons.play_circle_outline,
                    color: colors.brandGold,
                  ),
                ),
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
