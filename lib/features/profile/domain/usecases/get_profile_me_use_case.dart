import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../auth/data/models/me_model.dart';
import '../repository/profile_repo.dart';

@lazySingleton
class GetProfileMeUseCase implements UseCase<MeModel, NoParams> {
  GetProfileMeUseCase({required this.profile});

  final ProfileRepo profile;

  @override
  DataResponse<MeModel> call(NoParams params) => profile.getMe();
}
