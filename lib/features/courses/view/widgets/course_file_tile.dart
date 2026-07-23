import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/mock_course_details.dart';

class CourseFileTile extends StatelessWidget {
  const CourseFileTile({
    super.key,
    required this.file,
    required this.onOpen,
    this.isOpening = false,
  });

  final MockCourseFile file;
  final VoidCallback onOpen;
  final bool isOpening;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final icon = file.type == CourseFileType.pdf
        ? Icons.picture_as_pdf_outlined
        : Icons.description_outlined;

    return Material(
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
                      file.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${file.extensionLabel} • ${file.sizeLabel}',
                      style: textTheme.labelLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (isOpening)
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.primary,
                  ),
                )
              else
                IconButton(
                  onPressed: onOpen,
                  style: IconButton.styleFrom(
                    side: BorderSide(color: colors.goldBorder30),
                    foregroundColor: colors.primary,
                  ),
                  icon: const Icon(Icons.download_outlined),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
