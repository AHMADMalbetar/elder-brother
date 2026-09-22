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
import '../domain/usecases/register_use_case.dart';
import 'manager/bloc/auth_bloc.dart';
import 'widgets/auth_form_fields.dart';

@AutoRoutePage(path: '/register')
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _telegramController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _agreeTerms = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _telegramController.dispose();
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
    if (!_agreeTerms) {
      AppToast.showToast(
        context: context,
        message: 'auth.accept_terms'.tr(),
        type: ToastificationType.warning,
      );
      return;
    }
    final deviceName = await DeviceNameHelper.resolve();
    if (!mounted) return;

    bloc.add(
      RegisterEvent(
        params: RegisterParams(
          fullName: _nameController.text.trim(),
          phone: _formattedPhone(_phoneController.text),
          telegramUsername: _telegramController.text.trim(),
          password: _passwordController.text,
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
          switch (state.registerStatus) {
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
                message: 'auth.register_success'.tr(),
                type: ToastificationType.success,
              );
              context.pushRouteAndRemoveUntil('/waiting-activation');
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
                      const SizedBox(height: 12),
                      Center(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: const AppBrandLogo(width: 72, height: 72),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'auth.create_account'.tr(),
                        textAlign: TextAlign.center,
                        style: textTheme.headlineLarge?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'auth.register_subtitle'.tr(),
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 28),
                      AuthLabeledField(
                        label: 'auth.full_name'.tr(),
                        child: AuthTextField(
                          controller: _nameController,
                          prefixIcon: Icons.person_outline,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'auth.required_field'.tr()
                              : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AuthLabeledField(
                        label: 'auth.phone'.tr(),
                        child: AuthPhoneField(
                          controller: _phoneController,
                          validator: _phoneValidator,
                        ),
                      ),
                      const SizedBox(height: 16),
                      AuthLabeledField(
                        label: 'auth.telegram_username'.tr(),
                        child: AuthTextField(
                          controller: _telegramController,
                          prefixIcon: Icons.telegram,
                          hintText: 'auth.telegram_hint'.tr(),
                          validator: (v) => (v == null || v.trim().isEmpty)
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
                          validator: (v) => (v == null || v.isEmpty)
                              ? 'auth.required_field'.tr()
                              : null,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Checkbox(
                            value: _agreeTerms,
                            activeColor: colors.brandGold,
                            onChanged: (v) =>
                                setState(() => _agreeTerms = v ?? false),
                          ),
                          Expanded(
                            child: Text(
                              'auth.agree_terms'.tr(),
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      AppPressable(
                        child: FilledButton(
                          onPressed: state.registerStatus == BlocStatus.loading
                              ? null
                              : () => _submit(context.read<AuthBloc>()),
                          child: Text('auth.create_account_btn'.tr()),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'auth.have_account'.tr(),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                          TextButton(
                            onPressed: () => context.pushRoute('/login'),
                            child: Text(
                              'auth.sign_in'.tr(),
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
