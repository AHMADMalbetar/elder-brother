part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadProfileEvent extends ProfileEvent {}

class UpdateProfileEvent extends ProfileEvent {
  UpdateProfileEvent({required this.params});

  final UpdateMeParams params;
}

class UploadAvatarEvent extends ProfileEvent {
  UploadAvatarEvent({required this.filePath});

  final String filePath;
}

class UpdatePreferencesEvent extends ProfileEvent {
  UpdatePreferencesEvent({
    this.locale,
    this.smartNotifications,
    this.downloadQuality,
  });

  final String? locale;
  final bool? smartNotifications;
  final String? downloadQuality;
}
