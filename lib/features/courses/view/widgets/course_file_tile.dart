import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/course_details_model.dart';

class CourseFileTile extends StatelessWidget {
  const CourseFileTile({
    super.key,
    required this.file,
    required this.onOpen,
    this.isOpening = false,
    this.isDownloaded = false,
    this.isDownloading = false,
    this.statusLabel,
  });

  final CourseFileModel file;
  final VoidCallback onOpen;
  final bool isOpening;
  final bool isDownloaded;
  final bool isDownloading;
  final String? statusLabel;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final ext = (file.extension ?? '').toLowerCase();
    final icon = ext == 'pdf'
        ? Icons.picture_as_pdf_outlined
        : Icons.description_outlined;

    return AppPressable(
      enabled: !isOpening,
      child: Material(
        color: colors.surfaceLight.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(AppTheme.radiusButton),
        child: InkWell(
          onTap: isOpening ? null : onOpen,
          borderRadius: BorderRadius.circular(AppTheme.radiusButton),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusButton),
              border: Border.all(
                color: colors.goldBorder30.withValues(alpha: 0.67),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(AppTheme.radiusInput),
                  ),
                  child: Icon(icon, color: colors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        file.title ?? file.originalName ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${(file.extension ?? '').toUpperCase()} • ${file.sizeLabel ?? ''}',
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      if (statusLabel != null) ...[
                        const SizedBox(height: 6),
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
                                statusLabel!,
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
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedSwitcher(
                  duration: AppMotion.duration(context, AppMotion.micro),
                  child: isOpening
                      ? SizedBox(
                          key: const ValueKey('file-opening'),
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.primary,
                          ),
                        )
                      : !isDownloaded && file.isDownloadable
                      ? IconButton(
                          key: const ValueKey('file-download-action'),
                          onPressed: isDownloading ? null : onOpen,
                          style: IconButton.styleFrom(
                            side: BorderSide(color: colors.goldBorder30),
                            foregroundColor: colors.primary,
                          ),
                          icon: Icon(
                            isDownloading
                                ? Icons.downloading_outlined
                                : Icons.download_outlined,
                          ),
                        )
                      : const SizedBox.shrink(key: ValueKey('file-no-action')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
