import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/branding/app_brand_logo.dart';
import '../../../core/device/device_name_helper.dart';
import '../../../core/di/injection.dart';
import '../../../core/motion/app_motion.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/usecases/login_use_case.dart';
import 'manager/bloc/auth_bloc.dart';
import 'widgets/auth_form_fields.dart';

@AutoRoutePage(path: '/login')
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String _formattedPhone(String raw) {
    final digits = raw.trim().replaceAll(RegExp(r'\D'), '');
    return '+963$digits';
  }

  String? _phoneValidator(String? value) {
    final digits = value?.trim().replaceAll(RegExp(r'\D'), '') ?? '';
    if (digits.isEmpty) return 'auth.required_field'.tr();
    if (digits.length != 9) return 'auth.invalid_phone'.tr();
    return null;
  }

  Future<void> _submit(AuthBloc bloc) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final deviceName = await DeviceNameHelper.resolve();
    if (!mounted) return;

    bloc.add(
      LoginEvent(
        params: LoginParams(
          phone: _formattedPhone(_phoneController.text),
          password: _passwordController.text,
          deviceName: deviceName,
        ),
      ),
    );
  }

  void _routeAfterLogin(BuildContext context, AuthState state) {
    final next = state.login?.nextAction;
    switch (next) {
      case 'open_app':
        context.pushRouteAndRemoveUntil('/main');
      case 'await_admin_approval':
      case 'show_rejection':
        context.pushRouteAndRemoveUntil('/waiting-activation');
      default:
        final user = state.login?.user;
        if (user?.approved == true) {
          context.pushRouteAndRemoveUntil('/main');
        } else if (user?.pending == true || user?.rejected == true) {
          context.pushRouteAndRemoveUntil('/waiting-activation');
        } else {
          // A successful response without a known account state cannot be
          // safely treated as pending. Keep the user on an explicit retry
          // screen until /me can confirm the account.
          context.pushRouteAndRemoveUntil('/auth-verification-unavailable');
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider(
      create: (_) => getIt<AuthBloc>(),
      child: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          switch (state.loginStatus) {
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
                message: 'auth.login_success'.tr(),
                type: ToastificationType.success,
              );
              _routeAfterLogin(context, state);
            case BlocStatus.init:
            case null:
              break;
          }
        },
        builder: (context, state) {
          final colors = AppColors.of(context);

          return Scaffold(
            backgroundColor: colors.brandDark,
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.screenMargin,
                  vertical: 24,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 24),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: const AppBrandLogo(width: 96, height: 96),
                        ),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'auth.welcome_back'.tr(),
                        textAlign: TextAlign.center,
                        style: textTheme.headlineLarge?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'auth.login_subtitle'.tr(),
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 32),
                      AuthLabeledField(
                        label: 'auth.phone'.tr(),
                        child: AuthPhoneField(
                          controller: _phoneController,
                          validator: _phoneValidator,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AuthLabeledField(
                        label: 'auth.password'.tr(),
                        child: AuthPasswordField(
                          controller: _passwordController,
                          obscure: _obscurePassword,
                          onToggleObscure: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'auth.required_field'.tr()
                              : null,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton(
                          onPressed: () {},
                          child: Text(
                            'auth.forgot_password'.tr(),
                            style: textTheme.labelLarge?.copyWith(
                              color: colors.brandGold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      AppPressable(
                        child: FilledButton(
                          onPressed: state.loginStatus == BlocStatus.loading
                              ? null
                              : () => _submit(context.read<AuthBloc>()),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('auth.login'.tr()),
                              const SizedBox(width: 8),
                              const Icon(Icons.login, size: 20),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'auth.no_account'.tr(),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.pushRoute('/register'),
                            child: Text(
                              'auth.register_now'.tr(),
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.brandGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
