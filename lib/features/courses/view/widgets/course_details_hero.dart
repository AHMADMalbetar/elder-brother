import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class CourseDetailsHero extends StatelessWidget {
  const CourseDetailsHero({
    super.key,
    this.heroUrl,
    this.heroAsset,
    required this.videoCount,
    required this.fileCount,
    required this.onPlay,
  });

  final String? heroUrl;
  final String? heroAsset;
  final int videoCount;
  final int fileCount;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    Widget image;
    if (heroUrl != null && heroUrl!.isNotEmpty) {
      image = Image.network(
        heroUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          color: colors.surfaceContainer,
          child: Icon(
            Icons.menu_book_outlined,
            color: colors.brandGold,
            size: 48,
          ),
        ),
      );
    } else if (heroAsset != null && heroAsset!.isNotEmpty) {
      image = Image.asset(
        heroAsset!,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          color: colors.surfaceContainer,
          child: Icon(
            Icons.menu_book_outlined,
            color: colors.brandGold,
            size: 48,
          ),
        ),
      );
    } else {
      image = Container(
        color: colors.surfaceContainer,
        child: Icon(
          Icons.menu_book_outlined,
          color: colors.brandGold,
          size: 48,
        ),
      );
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Stack(
        fit: StackFit.expand,
        children: [
          image,
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, colors.brandDark],
              ),
            ),
          ),
          Center(
            child: AppPressable(
              pressedScale: 0.97,
              child: Material(
                color: colors.primary.withValues(alpha: 0.2),
                shape: CircleBorder(
                  side: BorderSide(color: colors.primary, width: 2),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onPlay,
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: colors.primary,
                      size: 48,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: AppTheme.screenMargin,
            bottom: 20,
            left: AppTheme.screenMargin,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _StatBadge(
                  icon: Icons.video_library_outlined,
                  label: 'courses.video_count'.tr(args: ['$videoCount']),
                ),
                _StatBadge(
                  icon: Icons.description_outlined,
                  label: 'courses.file_count'.tr(args: ['$fileCount']),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  const _StatBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors.surfaceContainer.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: colors.goldBorder30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colors.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: colors.primary),
          ),
        ],
      ),
    );
  }
}
