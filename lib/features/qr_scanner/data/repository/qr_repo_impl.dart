import 'package:common_package/helpers/error_handler.dart';
import 'package:common_package/helpers/typedef.dart';
import 'package:injectable/injectable.dart';

import '../../domain/repository/qr_repo.dart';
import '../../domain/usecases/preview_qr_use_case.dart';
import '../../domain/usecases/redeem_enrollment_code_use_case.dart';
import '../models/qr_preview_model.dart';
import '../models/redeem_enrollment_model.dart';
import '../source/qr_remote_data_source.dart';

@LazySingleton(as: QrRepo)
class QrRepoImpl with HandlingException implements QrRepo {
  QrRepoImpl({required this.qrRemoteDataSource});

  final QrRemoteDataSource qrRemoteDataSource;

  @override
  DataResponse<QrPreviewModel> preview(PreviewQrParams params) {
    return wrapHandlingException(
      tryCall: () => qrRemoteDataSource.preview(params),
    );
  }

  @override
  DataResponse<RedeemEnrollmentModel> redeem(
    RedeemEnrollmentCodeParams params,
  ) {
    return wrapHandlingException(
      tryCall: () => qrRemoteDataSource.redeem(params),
    );
  }
}
