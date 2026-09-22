import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/login_model.dart';
import '../../../data/models/logout_model.dart';
import '../../../data/models/me_model.dart';
import '../../../data/models/register_model.dart';
import '../../../data/models/verify_otp_model.dart';
import '../../../data/models/user_model.dart';
import '../../../domain/auth_session.dart';
import '../../../domain/usecases/get_me_use_case.dart';
import '../../../domain/usecases/login_use_case.dart';
import '../../../domain/usecases/logout_use_case.dart';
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
    this.getMeUseCase,
    this.logoutUseCase,
  ) : super(AuthState()) {
    on<LoginEvent>(_login);
    on<RegisterEvent>(_register);
    on<VerifyOtpEvent>(_verifyOtp);
    on<GetMeEvent>(_getMe);
    on<LogoutEvent>(_logout);
  }

  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final GetMeUseCase getMeUseCase;
  final LogoutUseCase logoutUseCase;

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
        await AuthSession.setActiveOwnerFromPhone(
          r.user?.phone ?? event.params.phone,
        );
        final next = r.nextAction;
        if (r.user != null) {
          await _cacheAccountStatus(r.user!);
        }
        if (next == 'open_app' && AuthSession.lastKnownAccountStatus == null) {
          // A successful login that explicitly opens the app is a server
          // confirmation of the approved state, even when the response does
          // not include a user object.
          await AuthSession.saveLastKnownAccountStatus('approved');
        } else if (next == 'await_admin_approval' || next == 'show_rejection') {
          // nextAction is also a server-confirmed state when the response
          // omits status flags from the user object.
          await AuthSession.saveLastKnownAccountStatus(
            next == 'show_rejection' ? 'rejected' : 'pending',
          );
        }
        if (next == 'await_admin_approval' || next == 'show_rejection') {
          await AuthSession.setNeedsAdminApproval();
        } else if (next == 'open_app') {
          await AuthSession.clearNeedsAdminApproval();
        }
        emit(state.copyWith(loginStatus: BlocStatus.success, login: r));
      },
    );
  }

  Future<void> _register(RegisterEvent event, Emitter<AuthState> emit) async {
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
        final token = r.token;
        if (token != null && token.isNotEmpty) {
          await AuthSession.saveToken(token);
        }
        await AuthSession.setActiveOwnerFromPhone(
          r.user?.phone ?? event.params.phone,
        );
        if (r.user != null) {
          await _cacheAccountStatus(r.user!);
        } else if (r.nextAction == 'await_admin_approval' ||
            r.nextAction == 'show_rejection') {
          // The registration response itself may confirm the state through
          // nextAction even when it omits a user object. A token alone is not
          // enough to create an offline approval cache.
          await AuthSession.saveLastKnownAccountStatus(
            r.nextAction == 'show_rejection' ? 'rejected' : 'pending',
          );
        }
        await AuthSession.clearNeedsVerify();
        await AuthSession.setNeedsAdminApproval();
        emit(state.copyWith(registerStatus: BlocStatus.success, register: r));
      },
    );
  }

  Future<void> _verifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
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
        await AuthSession.setActiveOwnerFromPhone(
          AuthSession.verifyPhone ?? '',
        );
        if (r.user != null) {
          await _cacheAccountStatus(r.user!);
        } else if (r.nextAction == 'await_admin_approval' ||
            r.nextAction == 'show_rejection') {
          // Do not infer pending status from the presence of a token. Only a
          // server state or explicit nextAction can seed the offline cache.
          await AuthSession.saveLastKnownAccountStatus(
            r.nextAction == 'show_rejection' ? 'rejected' : 'pending',
          );
        }
        await AuthSession.clearNeedsVerify();
        await AuthSession.setNeedsAdminApproval();
        emit(state.copyWith(verifyOtpStatus: BlocStatus.success, verifyOtp: r));
      },
    );
  }

  Future<void> _getMe(GetMeEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(meStatus: BlocStatus.loading, clearMeError: true));
    final res = await getMeUseCase(NoParams());
    await res.fold(
      (l) async {
        final unauthenticated = l is UnauthenticatedFailure;
        final invalidSession =
            unauthenticated ||
            l is UserBlockedFailure ||
            l is UserNotAllowedFailure;
        final transient = _isTransientFailure(l);
        if (invalidSession) {
          await AuthSession.clearSession();
        }
        emit(
          state.copyWith(
            meStatus: BlocStatus.failed,
            errorMessage: l.message,
            meUnauthenticated: invalidSession,
            meTransientFailure: transient,
          ),
        );
      },
      (r) async {
        if (r.user.phone != null) {
          await AuthSession.setActiveOwnerFromPhone(r.user.phone!);
        }
        if (r.user.approved) {
          await AuthSession.clearNeedsAdminApproval();
        } else if (r.user.pending || r.user.rejected) {
          await AuthSession.setNeedsAdminApproval();
        }
        await _cacheAccountStatus(r.user);
        emit(
          state.copyWith(
            meStatus: BlocStatus.success,
            me: r,
            meUnauthenticated: false,
            meTransientFailure: false,
          ),
        );
      },
    );
  }

  Future<void> _cacheAccountStatus(UserModel user) async {
    final status = user.approved
        ? 'approved'
        : user.rejected
        ? 'rejected'
        : user.pending
        ? 'pending'
        : null;
    if (status != null) {
      await AuthSession.saveLastKnownAccountStatus(status);
    }
  }

  static bool _isTransientFailure(Failure failure) {
    if (failure is! ServerFailure) return false;
    final code = failure.statusCode ?? -1;
    return code <= 0 || code >= 500;
  }

  Future<void> _logout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(state.copyWith(logoutStatus: BlocStatus.loading));
    final res = await logoutUseCase(NoParams());
    await res.fold(
      (l) async {
        await AuthSession.clearSession();
        emit(
          state.copyWith(
            logoutStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) async {
        await AuthSession.clearSession();
        emit(state.copyWith(logoutStatus: BlocStatus.success, logout: r));
      },
    );
  }
}
