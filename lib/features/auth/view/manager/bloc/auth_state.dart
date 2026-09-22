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
    this.me,
    this.meStatus,
    this.meUnauthenticated = false,
    this.meTransientFailure = false,
    this.logout,
    this.logoutStatus,
  });

  final BlocStatus? loginStatus;
  final LoginModel? login;
  final BlocStatus? registerStatus;
  final RegisterModel? register;
  final BlocStatus? verifyOtpStatus;
  final VerifyOtpModel? verifyOtp;
  final BlocStatus? meStatus;
  final MeModel? me;
  final bool meUnauthenticated;
  final bool meTransientFailure;
  final BlocStatus? logoutStatus;
  final LogoutModel? logout;
  final String? errorMessage;

  AuthState copyWith({
    String? errorMessage,
    LoginModel? login,
    BlocStatus? loginStatus,
    RegisterModel? register,
    BlocStatus? registerStatus,
    VerifyOtpModel? verifyOtp,
    BlocStatus? verifyOtpStatus,
    MeModel? me,
    BlocStatus? meStatus,
    bool? meUnauthenticated,
    bool? meTransientFailure,
    LogoutModel? logout,
    BlocStatus? logoutStatus,
    bool clearMeError = false,
  }) {
    return AuthState(
      errorMessage: clearMeError ? null : (errorMessage ?? this.errorMessage),
      login: login ?? this.login,
      loginStatus: loginStatus ?? this.loginStatus,
      register: register ?? this.register,
      registerStatus: registerStatus ?? this.registerStatus,
      verifyOtp: verifyOtp ?? this.verifyOtp,
      verifyOtpStatus: verifyOtpStatus ?? this.verifyOtpStatus,
      me: me ?? this.me,
      meStatus: meStatus ?? this.meStatus,
      meUnauthenticated: meUnauthenticated ?? this.meUnauthenticated,
      meTransientFailure: meTransientFailure ?? this.meTransientFailure,
      logout: logout ?? this.logout,
      logoutStatus: logoutStatus ?? this.logoutStatus,
    );
  }
}
