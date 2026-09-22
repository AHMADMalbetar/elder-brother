import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/redeem_enrollment_model.dart';
import '../repository/qr_repo.dart';

@lazySingleton
class RedeemEnrollmentCodeUseCase
    implements UseCase<RedeemEnrollmentModel, RedeemEnrollmentCodeParams> {
  RedeemEnrollmentCodeUseCase({required this.qr});

  final QrRepo qr;

  @override
  DataResponse<RedeemEnrollmentModel> call(RedeemEnrollmentCodeParams params) =>
      qr.redeem(params);
}

class RedeemEnrollmentCodeParams with Params {
  RedeemEnrollmentCodeParams({required this.code, this.confirm = true});

  final String code;
  final bool confirm;

  @override
  BodyMap getBody() => {'code': code, 'confirm': confirm};
}
