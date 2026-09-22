import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/subject_model.dart';
import '../repository/home_repo.dart';

@lazySingleton
class GetSubjectsUseCase
    implements UseCase<List<SubjectModel>, GetSubjectsParams> {
  GetSubjectsUseCase({required this.home});

  final HomeRepo home;

  @override
  DataResponse<List<SubjectModel>> call(GetSubjectsParams params) =>
      home.getSubjects(params.academicYearId, q: params.q);
}

class GetSubjectsParams {
  GetSubjectsParams({required this.academicYearId, this.q});

  final int academicYearId;
  final String? q;
}
