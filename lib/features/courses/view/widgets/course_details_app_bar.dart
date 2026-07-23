import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class CourseDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CourseDetailsAppBar({
    super.key,
    required this.title,
    required this.onShare,
    this.avatarAsset = 'assets/stitch/profile/avatar.jpg',
  });

  final String title;
  final VoidCallback onShare;
  final String avatarAsset;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return AppBar(
      backgroundColor: colors.background.withValues(alpha: 0.92),
      surfaceTintColor: Colors.transparent,
      leading: IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: Icon(Icons.arrow_back, color: colors.primary),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: colors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
      centerTitle: false,
      actions: [
        IconButton(
          onPressed: onShare,
          icon: Icon(
            Icons.share_outlined,
            color: colors.onSurfaceVariant,
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: AppTheme.gutter),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: colors.surfaceContainerHighest,
            backgroundImage: AssetImage(avatarAsset),
            onBackgroundImageError: (_, _) {},
          ),
        ),
      ],
    );
  }
}
