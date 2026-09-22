import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/me_model.dart';
import '../repository/auth_repo.dart';

@lazySingleton
class GetMeUseCase implements UseCase<MeModel, NoParams> {
  GetMeUseCase({required this.auth});

  final AuthRepo auth;

  @override
  DataResponse<MeModel> call(NoParams params) {
    return auth.getMe();
  }
}
