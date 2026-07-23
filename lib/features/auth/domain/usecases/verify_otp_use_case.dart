import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/verify_otp_model.dart';
import '../repository/auth_repo.dart';

@lazySingleton
class VerifyOtpUseCase implements UseCase<VerifyOtpModel, VerifyOtpParams> {
  VerifyOtpUseCase({required this.auth});

  final AuthRepo auth;

  @override
  DataResponse<VerifyOtpModel> call(VerifyOtpParams params) {
    return auth.verifyOtp(params);
  }
}

class VerifyOtpParams with Params {
  VerifyOtpParams({required this.phone, required this.otp});

  final String phone;
  final String otp;

  @override
  BodyMap getBody() => {
        'phone': phone,
        'otp': otp,
      };
}
