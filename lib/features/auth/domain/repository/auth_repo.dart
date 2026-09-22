import 'package:common_package/helpers/typedef.dart';

import '../../data/models/login_model.dart';
import '../../data/models/logout_model.dart';
import '../../data/models/me_model.dart';
import '../../data/models/register_model.dart';
import '../../data/models/verify_otp_model.dart';
import '../usecases/login_use_case.dart';
import '../usecases/register_use_case.dart';
import '../usecases/verify_otp_use_case.dart';

abstract class AuthRepo {
  DataResponse<LoginModel> login(LoginParams params);

  DataResponse<RegisterModel> register(RegisterParams params);

  DataResponse<VerifyOtpModel> verifyOtp(VerifyOtpParams params);

  DataResponse<MeModel> getMe();

  DataResponse<LogoutModel> logout();
}
