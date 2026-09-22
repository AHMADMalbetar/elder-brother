import '../data/models/study_category_record.dart';

class StudyCategorySummary {
  const StudyCategorySummary({
    required this.record,
    required this.fileCount,
    required this.lastUpdatedAt,
  });

  final StudyCategoryRecord record;
  final int fileCount;
  final DateTime lastUpdatedAt;

  int get id => record.id;
  String get name => record.name;
}
