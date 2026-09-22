import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../domain/usecases/login_use_case.dart';
import '../../domain/usecases/register_use_case.dart';
import '../../domain/usecases/verify_otp_use_case.dart';
import '../models/login_model.dart';
import '../models/logout_model.dart';
import '../models/me_model.dart';
import '../models/register_model.dart';
import '../models/verify_otp_model.dart';

@lazySingleton
class AuthRemoteDataSource with HandlingApiManager {
  AuthRemoteDataSource({required this.dioNetwork});

  final DioNetwork dioNetwork;

  Future<LoginModel> login(LoginParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.login,
        data: params.getBody(),
        params: params.getParams(),
      ),
      jsonConvert: loginModelFromJson,
    );
  }

  Future<RegisterModel> register(RegisterParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.register,
        data: params.getBody(),
        params: params.getParams(),
      ),
      jsonConvert: registerModelFromJson,
    );
  }

  Future<VerifyOtpModel> verifyOtp(VerifyOtpParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.verifyOtp,
        data: params.getBody(),
        params: params.getParams(),
      ),
      jsonConvert: verifyOtpModelFromJson,
    );
  }

  Future<MeModel> getMe() {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.getData(endPoint: ApiEndpoints.me),
      jsonConvert: meModelFromJson,
    );
  }

  Future<LogoutModel> logout() {
    return wrapHandlingApi(
      tryCall: () =>
          dioNetwork.postData(endPoint: ApiEndpoints.logout, data: const {}),
      jsonConvert: logoutModelFromJson,
    );
  }
}
