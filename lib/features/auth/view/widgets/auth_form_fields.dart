import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';

class AuthLabeledField extends StatelessWidget {
  const AuthLabeledField({super.key, required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.titleSmall?.copyWith(color: colors.brandGold),
        ),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}

InputDecoration _authDecoration({
  required AppColors colors,
  Widget? prefixIcon,
  Widget? suffixIcon,
  String? hintText,
}) {
  return InputDecoration(
    hintText: hintText,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: colors.surfaceContainer,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      borderSide: BorderSide(color: colors.goldBorder30),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      borderSide: BorderSide(color: colors.goldBorder30),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppTheme.radiusInput),
      borderSide: BorderSide(color: colors.brandGold),
    ),
  );
}

class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.controller,
    this.prefixIcon,
    this.validator,
    this.keyboardType,
    this.hintText,
  });

  final TextEditingController controller;
  final IconData? prefixIcon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      style: TextStyle(color: colors.textPrimary),
      decoration: _authDecoration(
        colors: colors,
        hintText: hintText,
        prefixIcon: prefixIcon == null
            ? null
            : Icon(prefixIcon, color: colors.onSurfaceVariant),
      ),
    );
  }
}

class AuthPasswordField extends StatelessWidget {
  const AuthPasswordField({
    super.key,
    required this.controller,
    required this.obscure,
    required this.onToggleObscure,
    this.validator,
  });

  final TextEditingController controller;
  final bool obscure;
  final VoidCallback onToggleObscure;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      style: TextStyle(color: colors.textPrimary),
      decoration: _authDecoration(
        colors: colors,
        prefixIcon: Icon(Icons.lock_outline, color: colors.onSurfaceVariant),
        suffixIcon: IconButton(
          onPressed: onToggleObscure,
          icon: Icon(
            obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class AuthPhoneField extends StatelessWidget {
  const AuthPhoneField({super.key, required this.controller, this.validator});

  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: TextInputType.phone,
            textDirection: ui.TextDirection.ltr,
            maxLength: 9,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(9),
            ],
            style: TextStyle(color: colors.textPrimary),
            decoration:
                _authDecoration(
                  colors: colors,
                  hintText: 'auth.phone_hint'.tr(),
                  prefixIcon: Icon(
                    Icons.phone_outlined,
                    color: colors.onSurfaceVariant,
                  ),
                ).copyWith(
                  counterStyle: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: colors.textSecondary),
                ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.surfaceContainer,
            borderRadius: BorderRadius.circular(AppTheme.radiusInput),
            border: Border.all(color: colors.goldBorder30),
          ),
          child: Directionality(
            key: const ValueKey('auth_country_code_direction'),
            textDirection: ui.TextDirection.ltr,
            child: Text(
              'auth.country_code'.tr(),
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: colors.textPrimary),
            ),
          ),
        ),
      ],
    );
  }
}
