import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/qr_preview_model.dart';
import '../repository/qr_repo.dart';

@lazySingleton
class PreviewQrUseCase implements UseCase<QrPreviewModel, PreviewQrParams> {
  PreviewQrUseCase({required this.qr});

  final QrRepo qr;

  @override
  DataResponse<QrPreviewModel> call(PreviewQrParams params) =>
      qr.preview(params);
}

class PreviewQrParams with Params {
  PreviewQrParams({required this.code});

  final String code;

  @override
  BodyMap getBody() => {'code': code};
}
