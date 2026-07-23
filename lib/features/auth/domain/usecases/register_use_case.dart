import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/register_model.dart';
import '../repository/auth_repo.dart';

@lazySingleton
class RegisterUseCase implements UseCase<RegisterModel, RegisterParams> {
  RegisterUseCase({required this.auth});

  final AuthRepo auth;

  @override
  DataResponse<RegisterModel> call(RegisterParams params) {
    return auth.register(params);
  }
}

class RegisterParams with Params {
  RegisterParams({
    required this.fullName,
    required this.phone,
    required this.password,
  });

  final String fullName;
  final String phone;
  final String password;

  @override
  BodyMap getBody() => {
        'full_name': fullName,
        'phone': phone,
        'password': password,
      };
}
