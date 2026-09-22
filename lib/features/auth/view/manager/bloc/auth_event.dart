part of 'auth_bloc.dart';

abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  LoginEvent({required this.params});

  final LoginParams params;
}

class RegisterEvent extends AuthEvent {
  RegisterEvent({required this.params});

  final RegisterParams params;
}

class VerifyOtpEvent extends AuthEvent {
  VerifyOtpEvent({required this.params});

  final VerifyOtpParams params;
}

class GetMeEvent extends AuthEvent {}

class LogoutEvent extends AuthEvent {}
