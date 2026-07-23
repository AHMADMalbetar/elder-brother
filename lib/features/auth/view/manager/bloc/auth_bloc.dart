import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/login_model.dart';
import '../../../data/models/register_model.dart';
import '../../../data/models/verify_otp_model.dart';
import '../../../domain/auth_session.dart';
import '../../../domain/usecases/login_use_case.dart';
import '../../../domain/usecases/register_use_case.dart';
import '../../../domain/usecases/verify_otp_use_case.dart';

part 'auth_event.dart';
part 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc(
    this.loginUseCase,
    this.registerUseCase,
    this.verifyOtpUseCase,
  ) : super(AuthState()) {
    on<LoginEvent>(_login);
    on<RegisterEvent>(_register);
    on<VerifyOtpEvent>(_verifyOtp);
  }

  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;

  Future<void> _login(LoginEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(loginStatus: BlocStatus.loading));
    final res = await loginUseCase(event.params);
    await res.fold(
      (l) async {
        emit(
          state.copyWith(
            loginStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) async {
        final token = r.token;
        if (token != null && token.isNotEmpty) {
          await AuthSession.saveToken(token);
          await AuthSession.clearNeedsVerify();
        }
        emit(state.copyWith(loginStatus: BlocStatus.success, login: r));
      },
    );
  }

  Future<void> _register(
    RegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(registerStatus: BlocStatus.loading));
    final res = await registerUseCase(event.params);
    await res.fold(
      (l) async {
        emit(
          state.copyWith(
            registerStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) async {
        await AuthSession.setNeedsVerify(phone: event.params.phone);
        emit(state.copyWith(registerStatus: BlocStatus.success, register: r));
      },
    );
  }

  Future<void> _verifyOtp(
    VerifyOtpEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(state.copyWith(verifyOtpStatus: BlocStatus.loading));
    final res = await verifyOtpUseCase(event.params);
    await res.fold(
      (l) async {
        emit(
          state.copyWith(
            verifyOtpStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) async {
        final token = r.token;
        if (token != null && token.isNotEmpty) {
          await AuthSession.saveToken(token);
        }
        await AuthSession.clearNeedsVerify();
        emit(
          state.copyWith(verifyOtpStatus: BlocStatus.success, verifyOtp: r),
        );
      },
    );
  }
}
