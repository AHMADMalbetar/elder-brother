import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/login_model.dart';
import '../repository/auth_repo.dart';

@lazySingleton
class LoginUseCase implements UseCase<LoginModel, LoginParams> {
  LoginUseCase({required this.auth});

  final AuthRepo auth;

  @override
  DataResponse<LoginModel> call(LoginParams params) {
    return auth.login(params);
  }
}

class LoginParams with Params {
  LoginParams({required this.phone, required this.password});

  final String phone;
  final String password;

  @override
  BodyMap getBody() => {
        'phone': phone,
        'password': password,
      };
}
