part of 'qr_bloc.dart';

class QrState {
  const QrState({
    this.previewStatus,
    this.redeemStatus,
    this.preview,
    this.redeem,
    this.pendingCode,
    this.errorMessage,
  });

  final BlocStatus? previewStatus;
  final BlocStatus? redeemStatus;
  final QrPreviewModel? preview;
  final RedeemEnrollmentModel? redeem;
  final String? pendingCode;
  final String? errorMessage;

  QrState copyWith({
    BlocStatus? previewStatus,
    BlocStatus? redeemStatus,
    QrPreviewModel? preview,
    RedeemEnrollmentModel? redeem,
    String? pendingCode,
    String? errorMessage,
    bool clearError = false,
  }) {
    return QrState(
      previewStatus: previewStatus ?? this.previewStatus,
      redeemStatus: redeemStatus ?? this.redeemStatus,
      preview: preview ?? this.preview,
      redeem: redeem ?? this.redeem,
      pendingCode: pendingCode ?? this.pendingCode,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
