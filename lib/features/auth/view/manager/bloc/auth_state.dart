part of 'auth_bloc.dart';

class AuthState {
  AuthState({
    this.errorMessage,
    this.login,
    this.loginStatus,
    this.register,
    this.registerStatus,
    this.verifyOtp,
    this.verifyOtpStatus,
  });

  final BlocStatus? loginStatus;
  final LoginModel? login;
  final BlocStatus? registerStatus;
  final RegisterModel? register;
  final BlocStatus? verifyOtpStatus;
  final VerifyOtpModel? verifyOtp;
  final String? errorMessage;

  AuthState copyWith({
    String? errorMessage,
    LoginModel? login,
    BlocStatus? loginStatus,
    RegisterModel? register,
    BlocStatus? registerStatus,
    VerifyOtpModel? verifyOtp,
    BlocStatus? verifyOtpStatus,
  }) {
    return AuthState(
      errorMessage: errorMessage ?? this.errorMessage,
      login: login ?? this.login,
      loginStatus: loginStatus ?? this.loginStatus,
      register: register ?? this.register,
      registerStatus: registerStatus ?? this.registerStatus,
      verifyOtp: verifyOtp ?? this.verifyOtp,
      verifyOtpStatus: verifyOtpStatus ?? this.verifyOtpStatus,
    );
  }
}
