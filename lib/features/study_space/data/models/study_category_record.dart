import 'package:isar_community/isar.dart';

part 'study_category_record.g.dart';

@collection
class StudyCategoryRecord {
  Id id = Isar.autoIncrement;

  @Index()
  late String ownerHash;

  late String name;
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();
}
