import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/auth_session.dart';
import 'manager/bloc/auth_bloc.dart';

@AutoRoutePage(path: '/auth-verification-unavailable')
class AuthVerificationUnavailableScreen extends StatelessWidget {
  const AuthVerificationUnavailableScreen({super.key});

  void _route(BuildContext context, AuthState state) {
    if (state.meUnauthenticated) {
      context.pushRouteAndRemoveUntil('/login');
      return;
    }
    if (state.meStatus == BlocStatus.success) {
      final user = state.me?.user;
      if (user?.approved == true) {
        context.pushRouteAndRemoveUntil('/main');
      } else if (user?.pending == true || user?.rejected == true) {
        context.pushRouteAndRemoveUntil('/waiting-activation');
      } else {
        // A successful /me response without a recognized account state is
        // still insufficient to claim that the account is pending.
        return;
      }
      return;
    }
    if (state.meTransientFailure) {
      switch (AuthSession.lastKnownAccountStatus) {
        case 'approved':
          context.pushRouteAndRemoveUntil('/main');
        case 'pending':
        case 'rejected':
          context.pushRouteAndRemoveUntil('/waiting-activation');
        case null:
          break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.meStatus == BlocStatus.failed &&
              !state.meTransientFailure &&
              !state.meUnauthenticated) {
            AppToast.showToast(
              context: context,
              message: 'auth.verification_unavailable'.tr(),
              type: ToastificationType.error,
            );
          }
          _route(context, state);
        },
        builder: (context, state) => Scaffold(
          backgroundColor: colors.brandDark,
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.cloud_off_outlined,
                      size: 72,
                      color: colors.primary,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'auth.verification_unavailable_title'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'auth.verification_unavailable'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 28),
                    FilledButton.icon(
                      onPressed: state.meStatus == BlocStatus.loading
                          ? null
                          : () => context.read<AuthBloc>().add(GetMeEvent()),
                      icon: const Icon(Icons.refresh),
                      label: Text('auth.retry'.tr()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
