import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../auth/data/models/me_model.dart';
import '../repository/profile_repo.dart';

@lazySingleton
class UpdateMeUseCase implements UseCase<MeModel, UpdateMeParams> {
  UpdateMeUseCase({required this.profile});

  final ProfileRepo profile;

  @override
  DataResponse<MeModel> call(UpdateMeParams params) => profile.updateMe(params);
}

class UpdateMeParams with Params {
  UpdateMeParams({
    this.fullName,
    this.telegramUsername,
    this.bio,
    this.locale,
    this.timezone,
  });

  final String? fullName;
  final String? telegramUsername;
  final String? bio;
  final String? locale;
  final String? timezone;

  @override
  BodyMap getBody() => {
    if (fullName != null) 'full_name': fullName,
    if (telegramUsername != null) 'telegram_username': telegramUsername,
    if (bio != null) 'bio': bio,
    if (locale != null) 'locale': locale,
    if (timezone != null) 'timezone': timezone,
  };
}
