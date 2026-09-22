import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_endpoints.dart';
import '../../domain/usecases/preview_qr_use_case.dart';
import '../../domain/usecases/redeem_enrollment_code_use_case.dart';
import '../models/qr_preview_model.dart';
import '../models/redeem_enrollment_model.dart';

@lazySingleton
class QrRemoteDataSource with HandlingApiManager {
  QrRemoteDataSource({required this.dioNetwork});

  final DioNetwork dioNetwork;

  Future<QrPreviewModel> preview(PreviewQrParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.qrPreview,
        data: params.getBody(),
      ),
      jsonConvert: qrPreviewModelFromJson,
    );
  }

  Future<RedeemEnrollmentModel> redeem(RedeemEnrollmentCodeParams params) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.qrRedeem,
        data: params.getBody(),
      ),
      jsonConvert: redeemEnrollmentModelFromJson,
    );
  }
}
