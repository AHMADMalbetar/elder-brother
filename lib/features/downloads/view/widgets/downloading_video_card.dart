import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/mock_downloads.dart';
import '../download_formatters.dart';
import 'download_progress_bar.dart';

class DownloadingVideoCard extends StatelessWidget {
  const DownloadingVideoCard({
    super.key,
    required this.item,
    required this.onTogglePause,
    required this.onCancel,
  });

  final MockVideoDownload item;
  final VoidCallback onTogglePause;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final isActive = item.status == DownloadStatus.downloading;

    return Container(
      padding: const EdgeInsets.all(AppTheme.cardPadding),
      decoration: BoxDecoration(
        color: colors.surfaceLight.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.goldBorder30.withValues(alpha: 0.67)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Thumbnail(url: item.thumbnailUrl, showSync: isActive),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: colors.textPrimary,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                children: [
                  _RoundAction(
                    icon: isActive ? Icons.pause : Icons.play_arrow,
                    color: colors.primary,
                    background: colors.secondaryContainer,
                    onTap: onTogglePause,
                  ),
                  const SizedBox(height: 8),
                  _RoundAction(
                    icon: Icons.close,
                    color: colors.error,
                    background: colors.surfaceVariant,
                    onTap: onCancel,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  formatProgressStatus(
                    progress: item.progress,
                    paused: !isActive,
                    speedMBps: item.speedMBps,
                  ),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ),
              Text(
                formatSizeOfTotal(
                  downloadedBytes: item.downloadedBytes,
                  totalBytes: item.totalBytes,
                ),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: isActive
                      ? colors.primary
                      : colors.onSurfaceVariant,
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          DownloadProgressBar(progress: item.progress, active: isActive),
        ],
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.url, required this.showSync});

  final String url;
  final bool showSync;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 96,
        height: 64,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(
              color: colors.surfaceContainer,
              child: Opacity(
                opacity: 0.6,
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => ColoredBox(
                    color: colors.surfaceContainerHigh,
                    child: Icon(
                      Icons.videocam_outlined,
                      color: colors.outline,
                    ),
                  ),
                ),
              ),
            ),
            if (showSync)
              Center(
                child: Icon(Icons.sync, color: colors.primary, size: 28),
              ),
          ],
        ),
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.icon,
    required this.color,
    required this.background,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 32,
          height: 32,
          child: Icon(icon, size: 16, color: color),
        ),
      ),
    );
  }
}
