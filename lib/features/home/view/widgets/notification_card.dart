import 'package:flutter/material.dart';

import '../../../../core/motion/app_motion.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../data/models/notification_model.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({required this.item, this.onTap, super.key});

  final NotificationModel item;
  final VoidCallback? onTap;

  IconData get _icon {
    final type = item.type?.toLowerCase() ?? '';
    if (type.contains('download')) return Icons.download_done;
    if (type.contains('message') || type.contains('chat')) {
      return Icons.chat_bubble_outline;
    }
    if (type.contains('warn') || type.contains('expir')) {
      return Icons.warning_rounded;
    }
    return Icons.school;
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final isUnread = !item.isRead;
    final iconColor = colors.primary;
    final iconBg = isUnread
        ? colors.secondaryContainer.withValues(alpha: 0.3)
        : colors.surfaceContainerHigh;

    return AppPressable(
      enabled: onTap != null,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          child: AnimatedOpacity(
            duration: AppMotion.duration(context, AppMotion.standard),
            opacity: isUnread ? 1 : 0.8,
            child: AnimatedContainer(
              duration: AppMotion.duration(context, AppMotion.standard),
              curve: AppMotion.enterCurve,
              constraints: const BoxConstraints(minHeight: 72),
              decoration: BoxDecoration(
                color: colors.surfaceContainer,
                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                border: Border(
                  top: BorderSide(
                    color: colors.goldBorder30.withValues(alpha: 0.2),
                  ),
                  bottom: BorderSide(
                    color: colors.goldBorder30.withValues(alpha: 0.2),
                  ),
                  left: BorderSide(
                    color: colors.goldBorder30.withValues(alpha: 0.2),
                  ),
                  right: BorderSide(
                    color: isUnread
                        ? colors.primary
                        : colors.goldBorder30.withValues(alpha: 0.2),
                    width: isUnread ? 4 : 1,
                  ),
                ),
                boxShadow: isUnread
                    ? [
                        BoxShadow(
                          color: colors.primary.withValues(alpha: 0.15),
                          blurRadius: 15,
                        ),
                      ]
                    : null,
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: iconBg,
                      border: Border.all(color: colors.goldBorder30),
                    ),
                    child: Icon(_icon, color: iconColor, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                item.title ?? item.body ?? '',
                                style: textTheme.bodyLarge?.copyWith(
                                  color: colors.onSurface,
                                  height: 1.3,
                                ),
                              ),
                            ),
                            if (isUnread) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(top: 6),
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                        if (item.body != null &&
                            item.body!.isNotEmpty &&
                            item.title != null) ...[
                          const SizedBox(height: 4),
                          Text(
                            item.body!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                        if (item.createdAt != null) ...[
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                size: 14,
                                color: colors.onSurfaceVariant,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                item.createdAt!,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
