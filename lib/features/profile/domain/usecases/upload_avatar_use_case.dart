import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../auth/data/models/me_model.dart';
import '../repository/profile_repo.dart';

@lazySingleton
class UploadAvatarUseCase implements UseCase<MeModel, UploadAvatarParams> {
  UploadAvatarUseCase({required this.profile});

  final ProfileRepo profile;

  @override
  DataResponse<MeModel> call(UploadAvatarParams params) =>
      profile.uploadAvatar(params);
}

class UploadAvatarParams with Params {
  UploadAvatarParams({required this.filePath});

  final String filePath;
}
