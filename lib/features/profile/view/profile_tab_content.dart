import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../auth/view/manager/bloc/auth_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/usecases/update_me_use_case.dart';
import 'manager/bloc/profile_bloc.dart';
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
  late final ProfileBloc _profileBloc;
  late final AuthBloc _authBloc;
  var _didRequestLoad = false;

  @override
  void initState() {
    super.initState();
    _profileBloc = getIt<ProfileBloc>();
    _authBloc = getIt<AuthBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_didRequestLoad) return;
      _didRequestLoad = true;
      _profileBloc.add(LoadProfileEvent());
    });
  }

  @override
  void dispose() {
    _profileBloc.close();
    _authBloc.close();
    super.dispose();
  }

  Future<void> _openEditProfile(ProfileState state) async {
    final user = state.user;
    if (user == null) return;

    final result = await showEditProfileSheet(
      context,
      user: user,
      onPickAvatar: () async {
        final path = await pickProfileImage();
        if (path == null) return null;
        _profileBloc.add(UploadAvatarEvent(filePath: path));
        return path;
      },
    );
    if (result == null || !mounted) return;

    _profileBloc.add(
      UpdateProfileEvent(
        params: UpdateMeParams(
          fullName: result.fullName,
          telegramUsername: result.telegramUsername,
        ),
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final colors = AppColors.of(ctx);
        return AlertDialog(
          backgroundColor: colors.surfaceContainer,
          title: Text('profile.logout_confirm_title'.tr()),
          content: Text('profile.logout_confirm_body'.tr()),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text('profile.cancel'.tr()),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text('profile.logout_confirm'.tr()),
            ),
          ],
        );
      },
    );
    if (confirmed != true || !mounted) return;
    _authBloc.add(LogoutEvent());
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _profileBloc),
        BlocProvider.value(value: _authBloc),
      ],
      child: MultiBlocListener(
        listeners: [
          BlocListener<ProfileBloc, ProfileState>(
            listenWhen: (p, c) => p.updateStatus != c.updateStatus,
            listener: (context, state) {
              switch (state.updateStatus) {
                case BlocStatus.loading:
                  Loading.show(context);
                case BlocStatus.failed:
                  Loading.close();
                  AppToast.showToast(
                    context: context,
                    message: state.errorMessage ?? 'profile.load_failed'.tr(),
                    type: ToastificationType.error,
                  );
                case BlocStatus.success:
                  Loading.close();
                  AppToast.showToast(
                    context: context,
                    message: 'profile.save_success'.tr(),
                    type: ToastificationType.success,
                  );
                case BlocStatus.init:
                case null:
                  break;
              }
            },
          ),
          BlocListener<ProfileBloc, ProfileState>(
            listenWhen: (p, c) => p.avatarStatus != c.avatarStatus,
            listener: (context, state) {
              switch (state.avatarStatus) {
                case BlocStatus.loading:
                  Loading.show(context);
                case BlocStatus.failed:
                  Loading.close();
                  AppToast.showToast(
                    context: context,
                    message: state.errorMessage ?? 'profile.load_failed'.tr(),
                    type: ToastificationType.error,
                  );
                case BlocStatus.success:
                  Loading.close();
                  AppToast.showToast(
                    context: context,
                    message: 'profile.save_success'.tr(),
                    type: ToastificationType.success,
                  );
                case BlocStatus.init:
                case null:
                  break;
              }
            },
          ),
          BlocListener<AuthBloc, AuthState>(
            listenWhen: (p, c) => p.logoutStatus != c.logoutStatus,
            listener: (context, state) {
              switch (state.logoutStatus) {
                case BlocStatus.loading:
                  Loading.show(context);
                case BlocStatus.failed:
                case BlocStatus.success:
                  Loading.close();
                  context.pushRouteAndRemoveUntil('/login');
                case BlocStatus.init:
                case null:
                  break;
              }
            },
          ),
        ],
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            final showBlockingLoader =
                !state.hasLoadedOnce && state.loadStatus == BlocStatus.loading;

            if (showBlockingLoader) {
              return AppMotionSwitcher(
                child: Scaffold(
                  key: const ValueKey('profile-loading'),
                  backgroundColor: colors.brandDark,
                  appBar: AppBar(title: Text('app.title'.tr())),
                  body: const Center(child: CircularProgressIndicator()),
                ),
              );
            }

            if (!state.hasLoadedOnce && state.loadStatus == BlocStatus.failed) {
              return AppMotionSwitcher(
                child: Scaffold(
                  key: const ValueKey('profile-error'),
                  backgroundColor: colors.brandDark,
                  appBar: AppBar(title: Text('app.title'.tr())),
                  body: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppTheme.screenMargin),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            state.errorMessage ?? 'profile.load_failed'.tr(),
                            textAlign: TextAlign.center,
                            style: TextStyle(color: colors.textSecondary),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: () => context.read<ProfileBloc>().add(
                              LoadProfileEvent(),
                            ),
                            child: Text('auth.retry'.tr()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }

            final user = state.user;
            final name = user?.name?.trim().isNotEmpty == true
                ? user!.name!
                : '—';
            final subtitle = user?.phone?.trim().isNotEmpty == true
                ? user!.phone!
                : (user?.telegramUsername ?? '');

            return AppMotionSwitcher(
              child: Scaffold(
                key: const ValueKey('profile-content'),
                backgroundColor: colors.brandDark,
                appBar: AppBar(
                  title: Text('app.title'.tr()),
                  actions: [
                    if (state.isRefreshing)
                      const Padding(
                        padding: EdgeInsetsDirectional.only(end: 16),
                        child: Center(
                          child: SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                body: RefreshIndicator(
                  onRefresh: () async {
                    context.read<ProfileBloc>().add(LoadProfileEvent());
                    await Future<void>.delayed(
                      const Duration(milliseconds: 400),
                    );
                  },
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(
                      AppTheme.screenMargin,
                      8,
                      AppTheme.screenMargin,
                      32,
                    ),
                    children: [
                      AppEntrance(
                        child: ProfileHeader(
                          fullName: name,
                          subtitle: subtitle,
                          avatarUrl: user?.avatarUrl,
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppEntrance(
                        delay: const Duration(milliseconds: 40),
                        child: ProfileStatsCard(
                          coursesCount: user?.coursesCount ?? 0,
                          hoursCount: (user?.watchedHours ?? 0).round(),
                        ),
                      ),
                      const SizedBox(height: 24),
                      AppEntrance(
                        delay: const Duration(milliseconds: 80),
                        child: Column(
                          children: [
                            ProfileMenuTile(
                              icon: Icons.edit_square,
                              label: 'profile.edit_profile'.tr(),
                              onTap: () => _openEditProfile(state),
                            ),
                            const SizedBox(height: 12),
                            ProfileMenuTile(
                              icon: Icons.settings_outlined,
                              label: 'profile.app_settings'.tr(),
                              onTap: () => showAppSettingsSheet(
                                context,
                                profileBloc: context.read<ProfileBloc>(),
                              ),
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
                              onTap: _confirmLogout,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
