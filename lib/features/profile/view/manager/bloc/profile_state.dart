part of 'profile_bloc.dart';

class ProfileState {
  const ProfileState({
    this.loadStatus,
    this.updateStatus,
    this.avatarStatus,
    this.prefsStatus,
    this.user,
    this.preferences,
    this.errorMessage,
    this.hasLoadedOnce = false,
    this.isRefreshing = false,
  });

  final BlocStatus? loadStatus;
  final BlocStatus? updateStatus;
  final BlocStatus? avatarStatus;
  final BlocStatus? prefsStatus;
  final UserModel? user;
  final PreferencesModel? preferences;
  final String? errorMessage;
  final bool hasLoadedOnce;
  final bool isRefreshing;

  ProfileState copyWith({
    BlocStatus? loadStatus,
    BlocStatus? updateStatus,
    BlocStatus? avatarStatus,
    BlocStatus? prefsStatus,
    UserModel? user,
    PreferencesModel? preferences,
    String? errorMessage,
    bool? hasLoadedOnce,
    bool? isRefreshing,
  }) {
    return ProfileState(
      loadStatus: loadStatus ?? this.loadStatus,
      updateStatus: updateStatus ?? this.updateStatus,
      avatarStatus: avatarStatus ?? this.avatarStatus,
      prefsStatus: prefsStatus ?? this.prefsStatus,
      user: user ?? this.user,
      preferences: preferences ?? this.preferences,
      errorMessage: errorMessage ?? this.errorMessage,
      hasLoadedOnce: hasLoadedOnce ?? this.hasLoadedOnce,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}
