import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_cubit.dart';

Future<void> showAppSettingsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => const AppSettingsSheet(),
  );
}

class AppSettingsSheet extends StatefulWidget {
  const AppSettingsSheet({super.key});

  @override
  State<AppSettingsSheet> createState() => _AppSettingsSheetState();
}

class _AppSettingsSheetState extends State<AppSettingsSheet> {
  bool _smartNotifications = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final isArabic = context.locale.languageCode == 'ar';
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;

    return Padding(
      padding: EdgeInsets.only(
        left: AppTheme.screenMargin,
        right: AppTheme.screenMargin,
        top: 8,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'profile.app_settings'.tr(),
                  style: textTheme.titleLarge?.copyWith(
                    color: colors.brandGold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(Icons.close, color: colors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SettingsToggleTile(
            icon: Icons.dark_mode_outlined,
            title: 'profile.dark_mode'.tr(),
            subtitle: 'profile.dark_mode_subtitle'.tr(),
            value: isDark,
            onChanged: (value) => context.read<ThemeCubit>().setDark(value),
          ),
          const SizedBox(height: 12),
          _SettingsToggleTile(
            icon: Icons.notifications_active_outlined,
            title: 'profile.smart_notifications'.tr(),
            subtitle: 'profile.smart_notifications_subtitle'.tr(),
            value: _smartNotifications,
            onChanged: (value) => setState(() => _smartNotifications = value),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Icon(Icons.language, color: colors.brandGold, size: 20),
              const SizedBox(width: 8),
              Text(
                'profile.app_language'.tr(),
                style: textTheme.titleMedium?.copyWith(
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _LanguageChip(
                  label: 'profile.lang_ar'.tr(),
                  selected: isArabic,
                  onTap: () => context.setLocale(const Locale('ar')),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _LanguageChip(
                  label: 'profile.lang_en'.tr(),
                  selected: !isArabic,
                  onTap: () => context.setLocale(const Locale('en')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsToggleTile extends StatelessWidget {
  const _SettingsToggleTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = AppColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        border: Border.all(color: colors.goldBorder30),
      ),
      child: Row(
        children: [
          Icon(icon, color: colors.brandGold),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: textTheme.labelLarge?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: colors.textPrimary,
            activeTrackColor: colors.brandGold,
            inactiveThumbColor: colors.textSecondary,
            inactiveTrackColor: colors.surfaceContainerHighest,
          ),
        ],
      ),
    );
  }
}

class _LanguageChip extends StatelessWidget {
  const _LanguageChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Material(
      color: selected
          ? colors.brandGold.withValues(alpha: 0.12)
          : colors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusInput),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusInput),
            border: Border.all(
              color: selected ? colors.brandGold : colors.goldBorder30,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                selected ? Icons.check_circle : Icons.circle_outlined,
                size: 18,
                color: selected ? colors.brandGold : colors.textSecondary,
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: selected
                            ? colors.textPrimary
                            : colors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
