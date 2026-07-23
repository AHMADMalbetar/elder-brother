import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/mock_downloads.dart';
import '../download_formatters.dart';

class CompletedFileCard extends StatelessWidget {
  const CompletedFileCard({
    super.key,
    required this.item,
    required this.onDelete,
  });

  final MockFileDownload item;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.goldBorder30.withValues(alpha: 0.33),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Icon(
              Icons.picture_as_pdf,
              color: colors.primary,
              size: 24,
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
                  formatCompletedMeta(
                    bytes: item.totalBytes,
                    completedAt: item.completedAt,
                  ),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDelete,
            icon: Icon(
              Icons.delete_outline,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
