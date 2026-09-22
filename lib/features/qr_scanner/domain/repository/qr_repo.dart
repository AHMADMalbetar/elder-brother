import 'package:common_package/helpers/typedef.dart';

import '../../data/models/qr_preview_model.dart';
import '../../data/models/redeem_enrollment_model.dart';
import '../usecases/preview_qr_use_case.dart';
import '../usecases/redeem_enrollment_code_use_case.dart';

abstract class QrRepo {
  DataResponse<QrPreviewModel> preview(PreviewQrParams params);

  DataResponse<RedeemEnrollmentModel> redeem(RedeemEnrollmentCodeParams params);
}
