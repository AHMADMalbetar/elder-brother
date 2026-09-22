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
  VerifyOtpParams({required this.phone, required this.otp, this.deviceName});

  final String phone;
  final String otp;
  final String? deviceName;

  @override
  BodyMap getBody() => {
    'phone': phone,
    'otp': otp,
    if (deviceName != null && deviceName!.isNotEmpty) 'deviceName': deviceName,
  };
}
