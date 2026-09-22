import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/branding/app_brand_logo.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/auth_session.dart';
import 'manager/bloc/auth_bloc.dart';

@AutoRoutePage(path: '/splash')
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final AuthBloc _authBloc;

  @override
  void initState() {
    super.initState();
    _authBloc = getIt<AuthBloc>();
    WidgetsBinding.instance.addPostFrameCallback((_) => _bootstrap());
  }

  @override
  void dispose() {
    _authBloc.close();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;

    if (AuthSession.hasToken) {
      _authBloc.add(GetMeEvent());
      return;
    }

    if (AuthSession.needsVerify) {
      await AuthSession.clearNeedsVerify();
      await AuthSession.setNeedsAdminApproval();
      if (!mounted) return;
      context.pushRouteAndRemoveUntil('/waiting-activation');
      return;
    }

    if (AuthSession.needsAdminApproval) {
      if (AuthSession.lastKnownAccountStatus != null) {
        context.pushRouteAndRemoveUntil('/waiting-activation');
      } else {
        // The flag alone is not proof of an account state. Do not show a
        // pending screen until the API or a token-bound cache confirms it.
        context.pushRouteAndRemoveUntil('/auth-verification-unavailable');
      }
      return;
    }

    context.pushRouteAndRemoveUntil('/login');
  }

  void _onMeResult(AuthState state) {
    if (state.meStatus != BlocStatus.success &&
        state.meStatus != BlocStatus.failed) {
      return;
    }

    if (state.meUnauthenticated) {
      context.pushRouteAndRemoveUntil('/login');
      return;
    }

    if (state.meStatus == BlocStatus.failed) {
      if (state.meTransientFailure) {
        _routeUsingCachedStatus(context);
      } else {
        context.pushRouteAndRemoveUntil('/auth-verification-unavailable');
      }
      return;
    }

    final user = state.me?.user;
    if (user == null) {
      context.pushRouteAndRemoveUntil('/login');
      return;
    }

    if (user.approved) {
      context.pushRouteAndRemoveUntil('/main');
    } else if (user.pending || user.rejected) {
      context.pushRouteAndRemoveUntil('/waiting-activation');
    } else {
      // A successful response without one of the recognized account states
      // does not prove that the account is pending. Keep the user on a
      // retryable verification screen instead of granting an untrusted
      // offline-style route.
      context.pushRouteAndRemoveUntil('/auth-verification-unavailable');
    }
  }

  void _routeUsingCachedStatus(BuildContext context) {
    switch (AuthSession.lastKnownAccountStatus) {
      case 'approved':
        context.pushRouteAndRemoveUntil('/main');
      case 'pending':
      case 'rejected':
        context.pushRouteAndRemoveUntil('/waiting-activation');
      case null:
        context.pushRouteAndRemoveUntil('/auth-verification-unavailable');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider.value(
      value: _authBloc,
      child: BlocListener<AuthBloc, AuthState>(
        listenWhen: (previous, current) =>
            previous.meStatus != current.meStatus,
        listener: (context, state) => _onMeResult(state),
        child: Scaffold(
          backgroundColor: colors.brandDark,
          body: SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),
                Center(
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: const AppBrandLogo(width: 140, height: 140),
                      ),
                      const SizedBox(height: 28),
                      Text(
                        'ELDER BROTHER',
                        style: textTheme.displaySmall?.copyWith(
                          color: colors.brandGold,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'auth.elite_mentorship'.tr(),
                        style: textTheme.labelLarge?.copyWith(
                          color: colors.onSurfaceVariant,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
                Padding(
                  padding: const EdgeInsets.only(bottom: 40),
                  child: SizedBox(
                    width: 28,
                    height: 28,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: colors.outline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
