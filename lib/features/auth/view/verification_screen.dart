import 'dart:async';
import 'dart:io';

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/auth_session.dart';
import '../domain/usecases/verify_otp_use_case.dart';
import 'manager/bloc/auth_bloc.dart';

@AutoRoutePage(path: '/verification')
class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  static const int _otpLength = 6;
  static const int _resendSeconds = 60;

  final List<TextEditingController> _controllers = List.generate(
    _otpLength,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    _otpLength,
    (_) => FocusNode(),
  );

  Timer? _timer;
  int _secondsLeft = _resendSeconds;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
        return;
      }
      setState(() => _secondsLeft -= 1);
    });
  }

  String get _otp => _controllers.map((c) => c.text).join();

  String get _phone => AuthSession.verifyPhone ?? '';

  String get _timerLabel {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void _submit(AuthBloc bloc) {
    if (_otp.length != _otpLength) {
      AppToast.showToast(
        context: context,
        message: 'auth.invalid_otp'.tr(),
        type: ToastificationType.warning,
      );
      return;
    }
    final deviceName = Platform.isIOS ? 'iOS phone' : 'Android phone';
    bloc.add(
      VerifyOtpEvent(
        params: VerifyOtpParams(
          phone: _phone,
          otp: _otp,
          deviceName: deviceName,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          switch (state.verifyOtpStatus) {
            case BlocStatus.loading:
              Loading.show(context);
            case BlocStatus.failed:
              Loading.close();
              AppToast.showToast(
                context: context,
                message: state.errorMessage ?? 'auth.required_field'.tr(),
                type: ToastificationType.error,
              );
            case BlocStatus.success:
              Loading.close();
              AppToast.showToast(
                context: context,
                message: 'auth.verify_success'.tr(),
                type: ToastificationType.success,
              );
              final status = AuthSession.lastKnownAccountStatus;
              if (status == 'pending' || status == 'rejected') {
                context.pushRouteAndRemoveUntil('/waiting-activation');
              } else {
                context.pushRouteAndRemoveUntil(
                  '/auth-verification-unavailable',
                );
              }
            case BlocStatus.init:
            case null:
              break;
          }
        },
        builder: (context, state) {
          final colors = AppColors.of(context);

          return Scaffold(
            backgroundColor: colors.brandDark,
            appBar: AppBar(
              backgroundColor: colors.brandDark,
              title: Text(
                'auth.brand_ar'.tr(),
                style: textTheme.titleLarge?.copyWith(color: colors.brandGold),
              ),
              leading: IconButton(
                onPressed: () => context.pushRouteAndRemoveUntil('/login'),
                icon: const Icon(Icons.arrow_forward),
              ),
            ),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.screenMargin,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: colors.surfaceContainer,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: colors.brandGold),
                      ),
                      child: Icon(
                        Icons.verified_user_outlined,
                        color: colors.brandGold,
                        size: 36,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'auth.verify_title'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.headlineLarge?.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'auth.verify_subtitle'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(_otpLength, (index) {
                          return SizedBox(
                            width: 44,
                            height: 52,
                            child: TextFormField(
                              controller: _controllers[index],
                              focusNode: _focusNodes[index],
                              textAlign: TextAlign.center,
                              keyboardType: TextInputType.number,
                              maxLength: 1,
                              style: textTheme.titleLarge?.copyWith(
                                color: colors.textPrimary,
                              ),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                              decoration: InputDecoration(
                                counterText: '',
                                filled: true,
                                fillColor: colors.surfaceContainer,
                                contentPadding: EdgeInsets.zero,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: colors.outlineVariant,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide(
                                    color: colors.primary,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                              onChanged: (value) {
                                if (value.isNotEmpty &&
                                    index < _otpLength - 1) {
                                  _focusNodes[index + 1].requestFocus();
                                }
                                if (value.isEmpty && index > 0) {
                                  _focusNodes[index - 1].requestFocus();
                                }
                              },
                            ),
                          );
                        }),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_secondsLeft > 0)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.schedule,
                            size: 16,
                            color: colors.brandGold,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'auth.resend_in'.tr(args: [_timerLabel]),
                            style: textTheme.labelLarge?.copyWith(
                              color: colors.brandGold,
                            ),
                          ),
                        ],
                      )
                    else
                      TextButton(
                        onPressed: _startTimer,
                        child: Text(
                          'auth.retry'.tr(),
                          style: textTheme.labelLarge?.copyWith(
                            color: colors.brandGold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    if (_secondsLeft > 0) ...[
                      const SizedBox(height: 4),
                      Text.rich(
                        TextSpan(
                          text: '${'auth.didnt_receive'.tr()} ',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.textSecondary,
                          ),
                          children: [
                            TextSpan(
                              text: 'auth.retry'.tr(),
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.textSecondary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      child: AppPressable(
                        child: FilledButton(
                          onPressed: state.verifyOtpStatus == BlocStatus.loading
                              ? null
                              : () => _submit(context.read<AuthBloc>()),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('auth.verify_now'.tr()),
                              const SizedBox(width: 8),
                              const Icon(Icons.arrow_back, size: 18),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text.rich(
                      TextSpan(
                        text: '${'auth.support_prefix'.tr()} ',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textSecondary,
                        ),
                        children: [
                          TextSpan(
                            text: 'auth.support_link'.tr(),
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.brandGold,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
