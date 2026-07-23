import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/mock_downloads.dart';
import '../download_formatters.dart';
import 'download_progress_bar.dart';

class DownloadingFileCard extends StatelessWidget {
  const DownloadingFileCard({
    super.key,
    required this.item,
    required this.onTogglePause,
    required this.onCancel,
  });

  final MockFileDownload item;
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
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.picture_as_pdf,
                  color: colors.primary,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatProgressStatus(
                        progress: item.progress,
                        paused: !isActive,
                        speedMBps: item.speedMBps,
                      ),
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
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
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
          ),
          const SizedBox(height: 6),
          DownloadProgressBar(progress: item.progress, active: isActive),
        ],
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
