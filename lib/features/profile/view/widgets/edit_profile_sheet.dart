import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/view/widgets/auth_form_fields.dart';

class EditProfileResult {
  const EditProfileResult({required this.fullName, this.telegramUsername});

  final String fullName;
  final String? telegramUsername;
}

Future<EditProfileResult?> showEditProfileSheet(
  BuildContext context, {
  required UserModel user,
  Future<String?> Function()? onPickAvatar,
}) {
  return showModalBottomSheet<EditProfileResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => EditProfileSheet(user: user, onPickAvatar: onPickAvatar),
  );
}

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({super.key, required this.user, this.onPickAvatar});

  final UserModel user;
  final Future<String?> Function()? onPickAvatar;

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _telegramController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name ?? '');
    _phoneController = TextEditingController(text: widget.user.phone ?? '');
    _telegramController = TextEditingController(
      text: widget.user.telegramUsername ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _telegramController.dispose();
    super.dispose();
  }

  Future<void> _changePhoto() async {
    final path = await widget.onPickAvatar?.call();
    if (path == null || !mounted) return;
    // Parent handles upload; sheet stays open for name edits.
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(
      EditProfileResult(
        fullName: _nameController.text.trim(),
        telegramUsername: _telegramController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final textTheme = Theme.of(context).textTheme;
    final avatarUrl = widget.user.avatarUrl?.trim();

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
                            child: avatarUrl != null && avatarUrl.isNotEmpty
                                ? Image.network(
                                    avatarUrl,
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            _avatarFallback(colors),
                                  )
                                : Image.asset(
                                    'assets/stitch/profile/avatar.jpg',
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            _avatarFallback(colors),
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
                              onTap: _changePhoto,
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
                label: 'profile.telegram_username'.tr(),
                child: AuthTextField(
                  controller: _telegramController,
                  prefixIcon: Icons.telegram,
                  hintText: 'auth.telegram_hint'.tr(),
                ),
              ),
              const SizedBox(height: 16),
              AuthLabeledField(
                label: 'profile.phone'.tr(),
                child: Directionality(
                  textDirection: ui.TextDirection.ltr,
                  child: AbsorbPointer(
                    child: AuthTextField(
                      controller: _phoneController,
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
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

  Widget _avatarFallback(AppColors colors) {
    return ColoredBox(
      color: colors.surfaceContainer,
      child: Icon(
        Icons.person,
        size: 48,
        color: colors.brandGold.withValues(alpha: 0.7),
      ),
    );
  }
}

Future<String?> pickProfileImage() async {
  final picker = ImagePicker();
  final file = await picker.pickImage(
    source: ImageSource.gallery,
    imageQuality: 85,
  );
  return file?.path;
}
