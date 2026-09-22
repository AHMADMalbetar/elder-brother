import 'dart:io';

import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../../auth/data/models/me_model.dart';
import '../models/preferences_model.dart';
import '../../domain/usecases/update_me_use_case.dart';
import '../../domain/usecases/update_preferences_use_case.dart';
import '../../domain/usecases/upload_avatar_use_case.dart';

@lazySingleton
class ProfileRemoteDataSource with HandlingApiManager {
  ProfileRemoteDataSource({required this.dioNetwork});

  final DioNetwork dioNetwork;

  Future<MeModel> getMe() {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(endPoint: ApiEndpoints.me),
      jsonConvert: meModelFromJson,
    );
  }

  Future<MeModel> updateMe(UpdateMeParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.patchData(
        endPoint: ApiEndpoints.me,
        data: params.getBody(),
        params: params.getParams(),
      ),
      jsonConvert: meModelFromJson,
    );
  }

  Future<MeModel> uploadAvatar(UploadAvatarParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.avatar,
        data: {'avatar': File(params.filePath)},
      ),
      jsonConvert: meModelFromJson,
    );
  }

  Future<PreferencesModel> updatePreferences(UpdatePreferencesParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.putData(
        endPoint: ApiEndpoints.preferences,
        data: params.getBody(),
      ),
      jsonConvert: preferencesModelFromJson,
    );
  }
}
