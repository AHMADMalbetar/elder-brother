import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/home_model.dart';
import '../repository/home_repo.dart';

@lazySingleton
class GetHomeUseCase implements UseCase<HomeModel, NoParams> {
  GetHomeUseCase({required this.home});

  final HomeRepo home;

  @override
  DataResponse<HomeModel> call(NoParams params) => home.getHome();
}
