import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../data/mock_profile.dart';
import 'widgets/app_settings_sheet.dart';
import 'widgets/edit_profile_sheet.dart';
import 'widgets/profile_header.dart';
import 'widgets/profile_menu_tile.dart';
import 'widgets/profile_stats_card.dart';

class ProfileTabContent extends StatefulWidget {
  const ProfileTabContent({super.key});

  @override
  State<ProfileTabContent> createState() => _ProfileTabContentState();
}

class _ProfileTabContentState extends State<ProfileTabContent> {
  MockProfile _profile = MockProfile.initial;

  Future<void> _openEditProfile() async {
    final result = await showEditProfileSheet(context, profile: _profile);
    if (result == null || !mounted) return;
    setState(() {
      _profile = _profile.copyWith(
        fullName: result.fullName,
        phone: result.phone,
      );
    });
    AppToast.showToast(
      context: context,
      message: 'profile.save_success'.tr(),
      type: ToastificationType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.brandDark,
      appBar: AppBar(title: Text('app.title'.tr())),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppTheme.screenMargin,
          8,
          AppTheme.screenMargin,
          32,
        ),
        children: [
          ProfileHeader(
            fullName: _profile.fullName,
            email: _profile.email,
            avatarAsset: _profile.avatarAsset,
          ),
          const SizedBox(height: 24),
          ProfileStatsCard(
            coursesCount: _profile.coursesCount,
            hoursCount: _profile.hoursCount,
          ),
          const SizedBox(height: 24),
          ProfileMenuTile(
            icon: Icons.edit_square,
            label: 'profile.edit_profile'.tr(),
            onTap: _openEditProfile,
          ),
          const SizedBox(height: 12),
          ProfileMenuTile(
            icon: Icons.settings_outlined,
            label: 'profile.app_settings'.tr(),
            onTap: () => showAppSettingsSheet(context),
          ),
          const SizedBox(height: 12),
          ProfileMenuTile(
            icon: Icons.help_outline,
            label: 'profile.help_support'.tr(),
            onTap: () {
              AppToast.showToast(
                context: context,
                message: 'profile.coming_soon'.tr(),
                type: ToastificationType.info,
              );
            },
          ),
          const SizedBox(height: 12),
          ProfileMenuTile(
            icon: Icons.logout,
            label: 'profile.logout'.tr(),
            destructive: true,
            showChevron: false,
            onTap: () => context.pushRouteAndRemoveUntil('/login'),
          ),
        ],
      ),
    );
  }
}
