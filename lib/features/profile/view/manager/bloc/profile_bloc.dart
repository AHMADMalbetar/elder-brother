import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../auth/data/models/user_model.dart';
import '../../../data/models/preferences_model.dart';
import '../../../domain/usecases/get_profile_me_use_case.dart';
import '../../../domain/usecases/update_me_use_case.dart';
import '../../../domain/usecases/update_preferences_use_case.dart';
import '../../../domain/usecases/upload_avatar_use_case.dart';

part 'profile_event.dart';
part 'profile_state.dart';

@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc(
    this.getProfileMeUseCase,
    this.updateMeUseCase,
    this.uploadAvatarUseCase,
    this.updatePreferencesUseCase,
  ) : super(const ProfileState()) {
    on<LoadProfileEvent>(_loadProfile);
    on<UpdateProfileEvent>(_updateProfile);
    on<UploadAvatarEvent>(_uploadAvatar);
    on<UpdatePreferencesEvent>(_updatePreferences);
  }

  final GetProfileMeUseCase getProfileMeUseCase;
  final UpdateMeUseCase updateMeUseCase;
  final UploadAvatarUseCase uploadAvatarUseCase;
  final UpdatePreferencesUseCase updatePreferencesUseCase;

  Future<void> _loadProfile(
    LoadProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final firstLoad = !state.hasLoadedOnce;
    if (firstLoad) {
      emit(state.copyWith(loadStatus: BlocStatus.loading));
    } else {
      emit(state.copyWith(isRefreshing: true));
    }

    final meRes = await getProfileMeUseCase(NoParams());

    UserModel? user;
    PreferencesModel? preferences;
    String? error;
    meRes.fold((l) => error = l.message, (r) {
      user = r.user;
      preferences = r.preferences;
    });

    if (user == null) {
      emit(
        state.copyWith(
          loadStatus: BlocStatus.failed,
          errorMessage: error,
          isRefreshing: false,
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        loadStatus: BlocStatus.success,
        user: user,
        preferences: preferences ?? state.preferences,
        hasLoadedOnce: true,
        isRefreshing: false,
      ),
    );
  }

  Future<void> _updateProfile(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(updateStatus: BlocStatus.loading));
    final res = await updateMeUseCase(event.params);
    res.fold(
      (l) {
        emit(
          state.copyWith(
            updateStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) {
        emit(
          state.copyWith(
            updateStatus: BlocStatus.success,
            user: r.user,
            preferences: r.preferences ?? state.preferences,
          ),
        );
      },
    );
  }

  Future<void> _uploadAvatar(
    UploadAvatarEvent event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(avatarStatus: BlocStatus.loading));
    final res = await uploadAvatarUseCase(
      UploadAvatarParams(filePath: event.filePath),
    );
    res.fold(
      (l) {
        emit(
          state.copyWith(
            avatarStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) {
        emit(state.copyWith(avatarStatus: BlocStatus.success, user: r.user));
      },
    );
  }

  Future<void> _updatePreferences(
    UpdatePreferencesEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final previous = state.preferences;
    final optimistic = PreferencesModel(
      locale: event.locale ?? previous?.locale,
      smartNotifications:
          event.smartNotifications ?? previous?.smartNotifications ?? true,
      downloadQuality:
          event.downloadQuality ?? previous?.downloadQuality ?? 'auto',
    );
    emit(
      state.copyWith(prefsStatus: BlocStatus.loading, preferences: optimistic),
    );
    final res = await updatePreferencesUseCase(
      UpdatePreferencesParams(
        locale: event.locale,
        smartNotifications: event.smartNotifications,
        downloadQuality: event.downloadQuality,
      ),
    );
    res.fold(
      (l) {
        emit(
          state.copyWith(
            prefsStatus: BlocStatus.failed,
            errorMessage: l.message,
            preferences: previous,
          ),
        );
      },
      (r) {
        emit(state.copyWith(prefsStatus: BlocStatus.success, preferences: r));
      },
    );
  }
}
