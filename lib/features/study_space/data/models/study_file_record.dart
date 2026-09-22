import 'package:isar_community/isar.dart';

part 'study_file_record.g.dart';

@collection
class StudyFileRecord {
  Id id = Isar.autoIncrement;

  @Index()
  late String ownerHash;

  @Index()
  late int categoryId;

  late String originalName;
  late String storedName;
  String? extension;
  String? mimeType;
  int sizeBytes = 0;
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();

  @ignore
  bool get isImage {
    final ext = extension?.toLowerCase();
    final mime = mimeType?.toLowerCase();
    return mime?.startsWith('image/') == true ||
        const {
          'jpg',
          'jpeg',
          'png',
          'gif',
          'webp',
          'heic',
          'heif',
          'bmp',
        }.contains(ext);
  }

  @ignore
  bool get isPdf {
    final ext = extension?.toLowerCase();
    final mime = mimeType?.toLowerCase();
    return ext == 'pdf' || mime == 'application/pdf';
  }
}
