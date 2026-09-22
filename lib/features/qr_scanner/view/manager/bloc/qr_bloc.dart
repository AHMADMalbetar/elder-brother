import 'package:common_package/common_package.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/models/qr_preview_model.dart';
import '../../../data/models/redeem_enrollment_model.dart';
import '../../../domain/usecases/preview_qr_use_case.dart';
import '../../../domain/usecases/redeem_enrollment_code_use_case.dart';

part 'qr_event.dart';
part 'qr_state.dart';

@injectable
class QrBloc extends Bloc<QrEvent, QrState> {
  QrBloc(this.previewQrUseCase, this.redeemEnrollmentCodeUseCase)
    : super(const QrState()) {
    on<PreviewCodeEvent>(_preview);
    on<RedeemCodeEvent>(_redeem);
    on<ClearQrEvent>(_clear);
  }

  final PreviewQrUseCase previewQrUseCase;
  final RedeemEnrollmentCodeUseCase redeemEnrollmentCodeUseCase;

  Future<void> _preview(PreviewCodeEvent event, Emitter<QrState> emit) async {
    emit(
      state.copyWith(
        previewStatus: BlocStatus.loading,
        clearError: true,
        pendingCode: event.code,
      ),
    );
    final res = await previewQrUseCase(PreviewQrParams(code: event.code));
    res.fold(
      (l) {
        emit(
          state.copyWith(
            previewStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) {
        emit(state.copyWith(previewStatus: BlocStatus.success, preview: r));
      },
    );
  }

  Future<void> _redeem(RedeemCodeEvent event, Emitter<QrState> emit) async {
    emit(state.copyWith(redeemStatus: BlocStatus.loading, clearError: true));
    final res = await redeemEnrollmentCodeUseCase(
      RedeemEnrollmentCodeParams(code: event.code, confirm: true),
    );
    res.fold(
      (l) {
        emit(
          state.copyWith(
            redeemStatus: BlocStatus.failed,
            errorMessage: l.message,
          ),
        );
      },
      (r) {
        emit(state.copyWith(redeemStatus: BlocStatus.success, redeem: r));
      },
    );
  }

  void _clear(ClearQrEvent event, Emitter<QrState> emit) {
    emit(const QrState());
  }
}
