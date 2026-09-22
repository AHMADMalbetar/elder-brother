import 'package:common_package/helpers/error_handler.dart';
import 'package:common_package/helpers/typedef.dart';
import 'package:injectable/injectable.dart';

import '../../../auth/data/models/me_model.dart';
import '../../domain/repository/profile_repo.dart';
import '../../domain/usecases/update_me_use_case.dart';
import '../../domain/usecases/update_preferences_use_case.dart';
import '../../domain/usecases/upload_avatar_use_case.dart';
import '../models/preferences_model.dart';
import '../source/profile_remote_data_source.dart';

@LazySingleton(as: ProfileRepo)
class ProfileRepoImpl with HandlingException implements ProfileRepo {
  ProfileRepoImpl({required this.profileRemoteDataSource});

  final ProfileRemoteDataSource profileRemoteDataSource;

  @override
  DataResponse<MeModel> getMe() {
    return wrapHandlingException(tryCall: profileRemoteDataSource.getMe);
  }

  @override
  DataResponse<MeModel> updateMe(UpdateMeParams params) {
    return wrapHandlingException(
      tryCall: () => profileRemoteDataSource.updateMe(params),
    );
  }

  @override
  DataResponse<MeModel> uploadAvatar(UploadAvatarParams params) {
    return wrapHandlingException(
      tryCall: () => profileRemoteDataSource.uploadAvatar(params),
    );
  }

  @override
  DataResponse<PreferencesModel> updatePreferences(
    UpdatePreferencesParams params,
  ) {
    return wrapHandlingException(
      tryCall: () => profileRemoteDataSource.updatePreferences(params),
    );
  }
}
