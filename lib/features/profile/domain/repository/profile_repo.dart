import 'package:common_package/helpers/typedef.dart';

import '../../../auth/data/models/me_model.dart';
import '../../data/models/preferences_model.dart';
import '../usecases/update_me_use_case.dart';
import '../usecases/update_preferences_use_case.dart';
import '../usecases/upload_avatar_use_case.dart';

abstract class ProfileRepo {
  DataResponse<MeModel> getMe();

  DataResponse<MeModel> updateMe(UpdateMeParams params);

  DataResponse<MeModel> uploadAvatar(UploadAvatarParams params);

  DataResponse<PreferencesModel> updatePreferences(
    UpdatePreferencesParams params,
  );
}
