import 'dart:async';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/injection.dart';
import 'core/routes/app_router.dart';
import 'core/security/device_security_service.dart';
import 'core/security/screen_security_service.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_theme_preset.dart';
import 'core/theme/focus_mode_coordinator.dart';
import 'core/theme/theme_cubit.dart';
import 'features/auth/view/splash_screen.dart';
import 'features/auth/domain/auth_session.dart';
import 'features/auth/domain/usecases/get_me_use_case.dart';
import 'features/downloads/data/services/offline_video_playback_service.dart';

class App extends StatefulWidget {
  const App({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> with WidgetsBindingObserver {
  bool _initialThemeHandled = false;
  bool _wasBackgrounded = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(FocusModeCoordinator.instance.setForeground(true));
    unawaited(getIt<ScreenSecurityService>().initialize());
    unawaited(getIt<DeviceSecurityService>().assess());
    _cleanupPlaybackFiles();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    unawaited(
      FocusModeCoordinator.instance.setForeground(
        state == AppLifecycleState.resumed,
      ),
    );
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _wasBackgrounded = true;
      _cleanupPlaybackFiles();
    } else if (state == AppLifecycleState.resumed && _wasBackgrounded) {
      _wasBackgrounded = false;
      unawaited(_refreshAuthSession());
    }
  }

  Future<void> _refreshAuthSession() async {
    if (!AuthSession.hasToken || !getIt.isRegistered<GetMeUseCase>()) return;
    final result = await getIt<GetMeUseCase>()(NoParams());
    await result.fold(
      (failure) async {
        if (failure is UnauthenticatedFailure ||
            failure is UserBlockedFailure ||
            failure is UserNotAllowedFailure) {
          await AuthSession.clearSession();
          if (!mounted) return;
          widget.navigatorKey.currentState?.pushNamedAndRemoveUntil(
            '/login',
            (_) => false,
          );
        }
      },
      (me) async {
        final user = me.user;
        if (user.phone != null) {
          await AuthSession.setActiveOwnerFromPhone(user.phone!);
        }
        if (user.approved) {
          await AuthSession.clearNeedsAdminApproval();
          await AuthSession.saveLastKnownAccountStatus('approved');
        } else if (user.rejected) {
          await AuthSession.setNeedsAdminApproval();
          await AuthSession.saveLastKnownAccountStatus('rejected');
        } else if (user.pending) {
          await AuthSession.setNeedsAdminApproval();
          await AuthSession.saveLastKnownAccountStatus('pending');
        }
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  void _cleanupPlaybackFiles() {
    if (!getIt.isRegistered<OfflineVideoPlaybackService>()) return;
    unawaited(getIt<OfflineVideoPlaybackService>().clearTempPlaybackFiles());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocListener<ThemeCubit, AppThemePreset>(
        listener: (context, preset) =>
            unawaited(_syncThemeFocus(context, preset)),
        child: BlocBuilder<ThemeCubit, AppThemePreset>(
          builder: (context, themePreset) {
            if (!_initialThemeHandled) {
              _initialThemeHandled = true;
              WidgetsBinding.instance.addPostFrameCallback((_) async {
                await _syncThemeFocus(context, themePreset);
                if (!context.mounted) return;
                final cubit = context.read<ThemeCubit>();
                if (themePreset == AppThemePreset.focus &&
                    !cubit.hasStoredPreference) {
                  await _promptInitialFocus(context);
                }
              });
            }
            return MaterialApp(
              navigatorKey: widget.navigatorKey,
              title: 'Elder Brother',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.forPreset(themePreset, locale: context.locale),
              locale: context.locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              onGenerateRoute: AppRouter.onGenerateRoute,
              home: const SplashScreen(),
            );
          },
        ),
      ),
    );
  }

  Future<void> _syncThemeFocus(
    BuildContext context,
    AppThemePreset preset,
  ) async {
    final coordinator = FocusModeCoordinator.instance;
    if (preset != AppThemePreset.focus) {
      await coordinator.release(FocusModeReason.focusTheme);
      return;
    }

    final capability = await coordinator.capability();
    if (capability == FocusCapability.permissionRequired ||
        capability == FocusCapability.failed) {
      if (!context.mounted) return;
      final cubit = context.read<ThemeCubit>();
      if (!cubit.hasStoredPreference) return;
      if (cubit.state == preset) {
        await cubit.setPreset(AppThemePreset.day);
      }
      return;
    }

    final result = await coordinator.acquire(FocusModeReason.focusTheme);
    if (result == FocusCapability.permissionRequired ||
        result == FocusCapability.failed) {
      if (context.mounted && context.read<ThemeCubit>().state == preset) {
        await context.read<ThemeCubit>().setPreset(AppThemePreset.day);
      }
    }
  }

  Future<void> _promptInitialFocus(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text('profile.focus_mode_title'.tr()),
        content: Text('profile.focus_mode_warning'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text('profile.theme_day'.tr()),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text('profile.focus_mode_continue'.tr()),
          ),
        ],
      ),
    );
    if (!context.mounted) return;

    final cubit = context.read<ThemeCubit>();
    if (confirmed != true) {
      await cubit.setPreset(AppThemePreset.day);
      return;
    }

    final coordinator = FocusModeCoordinator.instance;
    final capability = await coordinator.capability();
    if (!context.mounted) return;
    if (capability == FocusCapability.permissionRequired) {
      await coordinator.openPolicySettings();
      if (!context.mounted) return;
      await cubit.setPreset(AppThemePreset.day);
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
      if (!context.mounted || acknowledged != true) {
        await cubit.setPreset(AppThemePreset.day);
        return;
      }
    }
    if (capability == FocusCapability.failed) {
      await cubit.setPreset(AppThemePreset.day);
      return;
    }
    await cubit.setPreset(AppThemePreset.focus);
  }
}
