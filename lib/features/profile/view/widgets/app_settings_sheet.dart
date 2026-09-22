import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';
import 'package:common_package/common_package.dart';

import '../../../../core/app_icon/app_icon_cubit.dart';
import '../../../../core/app_icon/app_icon_option.dart';
import '../../../../core/localization/app_locale_storage.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_theme_preset.dart';
import '../../../../core/theme/focus_mode_coordinator.dart';
import '../../../../core/theme/theme_cubit.dart';
import '../manager/bloc/profile_bloc.dart';

Future<void> showAppSettingsSheet(
  BuildContext context, {
  required ProfileBloc profileBloc,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => MultiBlocProvider(
      providers: [
        BlocProvider.value(value: profileBloc),
        BlocProvider(create: (_) => AppIconCubit(AppIconService())..load()),
      ],
      child: const AppSettingsSheet(),
    ),
  );
}

class AppSettingsSheet extends StatefulWidget {
  const AppSettingsSheet({super.key});

  @override
  State<AppSettingsSheet> createState() => _AppSettingsSheetState();
}

class _AppSettingsSheetState extends State<AppSettingsSheet> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = AppColors.of(context);
    final isArabic = context.locale.languageCode == 'ar';
    final selectedPreset = context.watch<ThemeCubit>().state;

    return BlocListener<ProfileBloc, ProfileState>(
      listenWhen: (p, c) => p.prefsStatus != c.prefsStatus,
      listener: (context, state) {
        if (state.prefsStatus == BlocStatus.failed) {
          AppToast.showToast(
            context: context,
            message: state.errorMessage ?? 'profile.load_failed'.tr(),
            type: ToastificationType.error,
          );
        }
      },
      child: SingleChildScrollView(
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
            _ThemePresetPicker(
              selected: selectedPreset,
              onSelected: (preset) => _selectPreset(context, preset),
            ),
            const SizedBox(height: 12),
            BlocBuilder<AppIconCubit, AppIconState>(
              builder: (context, state) {
                if (state.loading || !state.supported) {
                  return const SizedBox.shrink();
                }
                return _AppIconSettingsTile(
                  selected: state.selected,
                  onTap: () => _showAppIconPicker(context),
                );
              },
            ),
            const SizedBox(height: 12),
            BlocBuilder<ProfileBloc, ProfileState>(
              buildWhen: (p, c) =>
                  p.preferences != c.preferences ||
                  p.prefsStatus != c.prefsStatus,
              builder: (context, state) {
                final enabled = state.preferences?.smartNotifications ?? true;
                return _SettingsToggleTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'profile.smart_notifications'.tr(),
                  subtitle: 'profile.smart_notifications_subtitle'.tr(),
                  value: enabled,
                  onChanged: (value) {
                    context.read<ProfileBloc>().add(
                      UpdatePreferencesEvent(smartNotifications: value),
                    );
                  },
                );
              },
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
                    onTap: () async {
                      await context.setLocale(const Locale('ar'));
                      await AppLocaleStorage.saveLanguageCode('ar');
                      if (!context.mounted) return;
                      context.read<ProfileBloc>().add(
                        UpdatePreferencesEvent(locale: 'ar'),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _LanguageChip(
                    label: 'profile.lang_en'.tr(),
                    selected: !isArabic,
                    onTap: () async {
                      await context.setLocale(const Locale('en'));
                      await AppLocaleStorage.saveLanguageCode('en');
                      if (!context.mounted) return;
                      context.read<ProfileBloc>().add(
                        UpdatePreferencesEvent(locale: 'en'),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectPreset(
    BuildContext context,
    AppThemePreset preset,
  ) async {
    final cubit = context.read<ThemeCubit>();
    if (preset == cubit.state) return;

    if (preset == AppThemePreset.focus) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text('profile.focus_mode_title'.tr()),
          content: Text('profile.focus_mode_warning'.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text('profile.cancel'.tr()),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text('profile.focus_mode_continue'.tr()),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;

      final coordinator = FocusModeCoordinator.instance;
      final capability = await coordinator.capability();
      if (!context.mounted) return;
      if (capability == FocusCapability.permissionRequired) {
        await coordinator.openPolicySettings();
        if (!context.mounted) return;
        AppToast.showToast(
          context: context,
          message: 'profile.focus_mode_permission'.tr(),
          type: ToastificationType.info,
        );
        return;
      }
      if (capability == FocusCapability.failed) {
        AppToast.showToast(
          context: context,
          message: 'profile.focus_mode_failed'.tr(),
          type: ToastificationType.error,
        );
        return;
      }
      if (capability == FocusCapability.unsupported) {
        final acknowledged = await showDialog<bool>(
          context: context,
          builder: (dialogContext) => AlertDialog(
            title: Text('profile.focus_mode_title'.tr()),
            content: Text('profile.focus_mode_ios_warning'.tr()),
            actions: [
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text('profile.focus_mode_continue'.tr()),
              ),
            ],
          ),
        );
        if (acknowledged != true || !context.mounted) return;
      }
    }

    await cubit.setPreset(preset);
  }

  Future<void> _showAppIconPicker(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => BlocProvider.value(
        value: context.read<AppIconCubit>(),
        child: const _AppIconPickerSheet(),
      ),
    );
  }
}

class _AppIconSettingsTile extends StatelessWidget {
  const _AppIconSettingsTile({required this.selected, required this.onTap});

  final AppIconOption selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      label: '${'profile.app_icon'.tr()}. ${selected.labelKey.tr()}',
      child: Material(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          child: Container(
            constraints: const BoxConstraints(minHeight: 72),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              border: Border.all(color: colors.accentBorder),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    selected.previewAsset,
                    width: 52,
                    height: 52,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Icon(
                      Icons.apps_outlined,
                      color: colors.primary,
                      size: 32,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'profile.app_icon'.tr(),
                        style: textTheme.titleMedium?.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        selected.labelKey.tr(),
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: colors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AppIconPickerSheet extends StatelessWidget {
  const _AppIconPickerSheet();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final state = context.watch<AppIconCubit>().state;
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: AppTheme.screenMargin,
        right: AppTheme.screenMargin,
        top: 12,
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
                  'profile.app_icon_picker'.tr(),
                  style: textTheme.titleLarge?.copyWith(
                    color: colors.textPrimary,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: Icon(Icons.close, color: colors.textPrimary),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AppIconCatalog.options.length,
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 180,
              mainAxisExtent: 164,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final option = AppIconCatalog.options[index];
              return _AppIconOptionCard(
                option: option,
                selected: option.id == state.selected.id,
                changing: state.changing,
                onTap: () async {
                  final applied = await context.read<AppIconCubit>().select(
                    option,
                  );
                  if (!context.mounted) return;
                  if (applied) {
                    Navigator.of(context).pop();
                  } else {
                    AppToast.showToast(
                      context: context,
                      message: 'profile.app_icon_change_failed'.tr(),
                      type: ToastificationType.error,
                    );
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AppIconOptionCard extends StatelessWidget {
  const _AppIconOptionCard({
    required this.option,
    required this.selected,
    required this.changing,
    required this.onTap,
  });

  final AppIconOption option;
  final bool selected;
  final bool changing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      button: true,
      selected: selected,
      label: option.labelKey.tr(),
      child: Material(
        color: selected
            ? colors.primary.withValues(alpha: 0.12)
            : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        child: InkWell(
          onTap: changing ? null : onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              border: Border.all(
                color: selected ? colors.primary : colors.accentBorder,
                width: selected ? 2 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset(
                    option.previewAsset,
                    width: 76,
                    height: 76,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  option.labelKey.tr(),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: selected ? colors.primary : colors.textSecondary,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemePresetPicker extends StatelessWidget {
  const _ThemePresetPicker({required this.selected, required this.onSelected});

  final AppThemePreset selected;
  final ValueChanged<AppThemePreset> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(Icons.palette_outlined, color: colors.brandAccent, size: 20),
            const SizedBox(width: 8),
            Text(
              'profile.appearance'.tr(),
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: colors.textPrimary),
            ),
          ],
        ),
        const SizedBox(height: 10),
        for (final preset in AppThemePreset.values) ...[
          _ThemePresetTile(
            preset: preset,
            selected: preset == selected,
            onTap: () => onSelected(preset),
          ),
          if (preset != AppThemePreset.values.last) const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class _ThemePresetTile extends StatelessWidget {
  const _ThemePresetTile({
    required this.preset,
    required this.selected,
    required this.onTap,
  });

  final AppThemePreset preset;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final palette = switch (preset) {
      AppThemePreset.focus => AppColors.focus,
      AppThemePreset.day => AppColors.day,
      AppThemePreset.night => AppColors.night,
      AppThemePreset.violet => AppColors.violet,
    };
    final titleKey = switch (preset) {
      AppThemePreset.focus => 'profile.theme_focus',
      AppThemePreset.day => 'profile.theme_day',
      AppThemePreset.night => 'profile.theme_night',
      AppThemePreset.violet => 'profile.theme_violet',
    };
    final subtitleKey = switch (preset) {
      AppThemePreset.focus => 'profile.theme_focus_subtitle',
      AppThemePreset.day => 'profile.theme_day_subtitle',
      AppThemePreset.night => 'profile.theme_night_subtitle',
      AppThemePreset.violet => 'profile.theme_violet_subtitle',
    };

    return Semantics(
      button: true,
      selected: selected,
      label: '${titleKey.tr()}. ${subtitleKey.tr()}',
      child: Material(
        color: selected
            ? colors.primary.withValues(alpha: 0.12)
            : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
          child: Container(
            constraints: const BoxConstraints(minHeight: 68),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
              border: Border.all(
                color: selected ? colors.primary : colors.accentBorder,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                _PaletteSwatch(palette: palette),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titleKey.tr(),
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitleKey.tr(),
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: selected ? colors.primary : colors.textSecondary,
                  semanticLabel: selected
                      ? 'profile.selected'.tr()
                      : 'profile.not_selected'.tr(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PaletteSwatch extends StatelessWidget {
  const _PaletteSwatch({required this.palette});

  final AppColors palette;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: palette.background,
        shape: BoxShape.circle,
        border: Border.all(color: palette.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _dot(palette.primary),
          const SizedBox(width: 3),
          _dot(palette.secondary),
          const SizedBox(width: 3),
          _dot(palette.textPrimary),
        ],
      ),
    );
  }

  Widget _dot(Color color) => Container(
    width: 9,
    height: 9,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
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
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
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
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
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
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: selected ? colors.brandGold : colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppTheme.radiusInput),
        child: Container(
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppTheme.radiusInput),
            border: Border.all(
              color: selected ? colors.brandGold : colors.goldBorder30,
            ),
          ),
          child: Text(
            label,
            style: textTheme.titleSmall?.copyWith(
              color: selected ? colors.brandDark : colors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
