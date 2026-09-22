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
    required this.telegramUsername,
    required this.password,
    this.deviceName,
  });

  final String fullName;
  final String phone;
  final String telegramUsername;
  final String password;
  final String? deviceName;

  @override
  BodyMap getBody() => {
    'full_name': fullName,
    'phone': phone,
    'telegram_username': telegramUsername,
    'password': password,
    'password_confirmation': password,
    if (deviceName != null && deviceName!.isNotEmpty) 'device_name': deviceName,
  };
}
