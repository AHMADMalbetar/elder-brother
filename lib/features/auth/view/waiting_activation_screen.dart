import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/branding/app_brand_logo.dart';
import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/auth_session.dart';
import 'manager/bloc/auth_bloc.dart';

@AutoRoutePage(path: '/waiting-activation')
class WaitingActivationScreen extends StatelessWidget {
  const WaitingActivationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listenWhen: (previous, current) =>
            previous.meStatus != current.meStatus,
        listener: (context, state) {
          switch (state.meStatus) {
            case BlocStatus.loading:
              Loading.show(context);
            case BlocStatus.failed:
              Loading.close();
              if (state.meUnauthenticated) {
                context.pushRouteAndRemoveUntil('/login');
                return;
              }
              final cachedStatus = AuthSession.lastKnownAccountStatus;
              if (state.meTransientFailure) {
                if (cachedStatus == 'approved') {
                  context.pushRouteAndRemoveUntil('/main');
                } else if (cachedStatus == null) {
                  context.pushRouteAndRemoveUntil(
                    '/auth-verification-unavailable',
                  );
                }
                // A cached pending/rejected state keeps this screen visible
                // while the API is unavailable.
                return;
              }
              if (cachedStatus == null) {
                context.pushRouteAndRemoveUntil(
                  '/auth-verification-unavailable',
                );
                return;
              }
              AppToast.showToast(
                context: context,
                message: state.errorMessage ?? 'auth.required_field'.tr(),
                type: ToastificationType.error,
              );
            case BlocStatus.success:
              Loading.close();
              final user = state.me?.user;
              if (user == null) return;
              if (user.approved) {
                AppToast.showToast(
                  context: context,
                  message: 'auth.waiting_approved'.tr(),
                  type: ToastificationType.success,
                );
                context.pushRouteAndRemoveUntil('/main');
              } else if (user.rejected) {
                final reason = user.rejectionReason?.trim();
                AppToast.showToast(
                  context: context,
                  message: (reason != null && reason.isNotEmpty)
                      ? reason
                      : 'auth.waiting_rejected'.tr(),
                  type: ToastificationType.error,
                );
              } else {
                AppToast.showToast(
                  context: context,
                  message: 'auth.waiting_still_pending'.tr(),
                  type: ToastificationType.info,
                );
              }
            case BlocStatus.init:
            case null:
              break;
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: colors.brandDark,
            body: Stack(
              children: [
                Positioned(
                  top: -80,
                  right: -80,
                  child: IgnorePointer(
                    child: Container(
                      width: 220,
                      height: 220,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.primary.withValues(alpha: 0.05),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -60,
                  left: -60,
                  child: IgnorePointer(
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colors.secondaryContainer.withValues(
                          alpha: 0.12,
                        ),
                      ),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppTheme.screenMargin,
                    ),
                    child: Column(
                      children: [
                        const Spacer(flex: 2),
                        Center(
                          child: Container(
                            width: 160,
                            height: 160,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: colors.brandGold.withValues(
                                    alpha: 0.25,
                                  ),
                                  blurRadius: 40,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: const AppBrandLogo(
                                width: 160,
                                height: 160,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          'auth.waiting_title'.tr(),
                          textAlign: TextAlign.center,
                          style: textTheme.headlineLarge?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'auth.waiting_subtitle'.tr(),
                          textAlign: TextAlign.center,
                          style: textTheme.bodyLarge?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppTheme.cardPadding),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(
                              AppTheme.radiusCard,
                            ),
                            border: Border.all(color: colors.goldBorder30),
                          ),
                          child: Column(
                            children: [
                              _InfoRow(
                                icon: Icons.verified_user_outlined,
                                title: 'auth.waiting_quality_title'.tr(),
                                body: 'auth.waiting_quality_body'.tr(),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 16,
                                ),
                                child: Divider(
                                  height: 1,
                                  color: colors.goldBorder30,
                                ),
                              ),
                              _InfoRow(
                                icon: Icons.notifications_active_outlined,
                                title: 'auth.waiting_alerts_title'.tr(),
                                body: 'auth.waiting_alerts_body'.tr(),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          height: AppTheme.touchTarget,
                          child: AppPressable(
                            child: FilledButton(
                              onPressed: () =>
                                  context.read<AuthBloc>().add(GetMeEvent()),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.support_agent, size: 22),
                                  const SizedBox(width: 8),
                                  Text('auth.waiting_check'.tr()),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Spacer(flex: 2),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.title, required this.body});

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: colors.primary, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(
                  color: colors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                body,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
