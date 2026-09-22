import 'package:common_package/helpers/error_handler.dart';
import 'package:common_package/helpers/typedef.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repository/auth_repo.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/register_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';
import '../models/login_model.dart';
import '../models/logout_model.dart';
import '../models/me_model.dart';
import '../models/register_model.dart';
import '../models/verify_otp_model.dart';
import '../source/auth_remote_data_source.dart';

@LazySingleton(as: AuthRepo)
class AuthRepoImpl with HandlingException implements AuthRepo {
  AuthRepoImpl({required this.authRemoteDataSource});

  final AuthRemoteDataSource authRemoteDataSource;

  @override
  DataResponse<LoginModel> login(LoginParams params) {
    return wrapHandlingException(
      tryCall: () => authRemoteDataSource.login(params),
    );
  }

  @override
  DataResponse<RegisterModel> register(RegisterParams params) {
    return wrapHandlingException(
      tryCall: () => authRemoteDataSource.register(params),
    );
  }

  @override
  DataResponse<VerifyOtpModel> verifyOtp(VerifyOtpParams params) {
    return wrapHandlingException(
      tryCall: () => authRemoteDataSource.verifyOtp(params),
    );
  }

  @override
  DataResponse<MeModel> getMe() {
    return wrapHandlingException(tryCall: authRemoteDataSource.getMe);
  }

  @override
  DataResponse<LogoutModel> logout() {
    return wrapHandlingException(tryCall: authRemoteDataSource.logout);
  }
}
