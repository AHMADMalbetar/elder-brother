import 'dart:ui' as ui;

import 'package:common_package/common_package.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/view/widgets/auth_form_fields.dart';
import '../../data/mock_profile.dart';

class EditProfileResult {
  const EditProfileResult({
    required this.fullName,
    required this.phone,
  });

  final String fullName;
  final String phone;
}

Future<EditProfileResult?> showEditProfileSheet(
  BuildContext context, {
  required MockProfile profile,
}) {
  return showModalBottomSheet<EditProfileResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => EditProfileSheet(profile: profile),
  );
}

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({super.key, required this.profile});

  final MockProfile profile;

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.fullName);
    _phoneController = TextEditingController(text: widget.profile.phone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      EditProfileResult(
        fullName: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        left: AppTheme.screenMargin,
        right: AppTheme.screenMargin,
        top: 8,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'profile.edit_profile'.tr(),
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge?.copyWith(
                        color: colors.brandGold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close, color: colors.textPrimary),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Center(
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: colors.brandGold,
                              width: 2,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              widget.profile.avatarAsset,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  ColoredBox(
                                color: colors.surfaceContainer,
                                child: Icon(
                                  Icons.person,
                                  size: 48,
                                  color: colors.brandGold
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                            ),
                          ),
                        ),
                        PositionedDirectional(
                          end: -2,
                          bottom: -2,
                          child: Material(
                            color: colors.brandGold,
                            shape: const CircleBorder(),
                            child: InkWell(
                              customBorder: const CircleBorder(),
                              onTap: () {
                                AppToast.showToast(
                                  context: context,
                                  message: 'profile.photo_coming_soon'.tr(),
                                  type: ToastificationType.info,
                                );
                              },
                              child: SizedBox(
                                width: 32,
                                height: 32,
                                child: Icon(
                                  Icons.photo_camera_outlined,
                                  size: 16,
                                  color: colors.brandDark,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'profile.change_photo'.tr(),
                      style: textTheme.labelLarge?.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              AuthLabeledField(
                label: 'profile.full_name'.tr(),
                child: AuthTextField(
                  controller: _nameController,
                  prefixIcon: Icons.edit_outlined,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'auth.required_field'.tr();
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 16),
              AuthLabeledField(
                label: 'profile.phone'.tr(),
                child: Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: AuthTextField(
                    controller: _phoneController,
                    prefixIcon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'auth.required_field'.tr();
                      }
                      return null;
                    },
                  ),
                ),
              ),
              const SizedBox(height: 28),
              FilledButton(
                onPressed: _save,
                child: Text('profile.save_changes'.tr()),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'profile.cancel'.tr(),
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
