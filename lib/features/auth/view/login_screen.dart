import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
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

  // TODO(dev): Restore API login via AuthBloc when backend is ready.
  void _submit() {
    context.pushRouteAndRemoveUntil('/main');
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
              context.pushRouteAndRemoveUntil('/main');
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
                          child: const AppImage.asset(
                            'assets/auth/logo.png',
                            width: 96,
                            height: 96,
                            fit: BoxFit.cover,
                          ),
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
                          validator: (v) =>
                              (v == null || v.trim().isEmpty)
                                  ? 'auth.required_field'.tr()
                                  : null,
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
                          validator: (v) =>
                              (v == null || v.isEmpty)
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
                      FilledButton(
                        onPressed: _submit,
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
