import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class QrScannerTopBar extends StatelessWidget {
  const QrScannerTopBar({
    super.key,
    required this.torchOn,
    required this.torchEnabled,
    required this.onClose,
    required this.onToggleTorch,
  });

  final bool torchOn;
  final bool torchEnabled;
  final VoidCallback onClose;
  final VoidCallback onToggleTorch;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTheme.screenMargin,
          vertical: 16,
        ),
        child: Row(
          children: [
            _ChromeButton(
              icon: Icons.close,
              onTap: onClose,
            ),
            Expanded(
              child: Text(
                'qr_scanner.title'.tr(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      color: colors.primary,
                    ),
              ),
            ),
            _ChromeButton(
              icon: torchOn ? Icons.flash_off : Icons.flash_on,
              onTap: torchEnabled ? onToggleTorch : null,
              highlighted: torchOn,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChromeButton extends StatelessWidget {
  const _ChromeButton({
    required this.icon,
    required this.onTap,
    this.highlighted = false,
  });

  final IconData icon;
  final VoidCallback? onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final enabled = onTap != null;

    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: highlighted
            ? colors.primary
            : colors.surfaceContainer.withValues(alpha: 0.4),
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: AppTheme.touchTarget,
            height: AppTheme.touchTarget,
            child: Icon(
              icon,
              color: highlighted ? colors.onPrimary : colors.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}
