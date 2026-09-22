import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/logout_model.dart';
import '../repository/auth_repo.dart';

@lazySingleton
class LogoutUseCase implements UseCase<LogoutModel, NoParams> {
  LogoutUseCase({required this.auth});

  final AuthRepo auth;

  @override
  DataResponse<LogoutModel> call(NoParams params) {
    return auth.logout();
  }
}
