import 'package:isar_community/isar.dart';

part 'downloaded_media_record.g.dart';

@collection
class DownloadedMediaRecord {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String mediaKey;

  @Index()
  int remoteId = 0;

  @Index()
  int courseId = 0;

  @enumerated
  DownloadedMediaType type = DownloadedMediaType.video;

  @enumerated
  DownloadStatus status = DownloadStatus.queued;

  String? courseTitle;
  String? title;
  String? lessonLabel;
  String? originalName;
  String? extension;
  String? mimeType;
  String? quality;
  String? storage;
  String? signature;
  String? checksum;
  String? taskId;
  String? baseDirectory;
  String? directory;
  String? filename;
  String? errorMessage;
  String? passwordCipherText;
  String? passwordNonce;
  String? passwordMac;
  String? serverDownloadId;
  String? encryptionAlgorithm;
  String? nonceBase64;
  String? hmacBase64;
  String? sourceSha256;
  String? encryptedSha256;

  int sizeBytes = 0;
  int downloadedBytes = 0;
  int durationSeconds = 0;
  int lastPositionSeconds = 0;
  int passwordVersion = 1;
  int refreshAttempts = 0;
  int encryptedSizeBytes = 0;

  bool completionAckPending = false;
  bool licenseRevoked = false;

  DateTime? urlExpiresAt;
  DateTime createdAt = DateTime.now();
  DateTime updatedAt = DateTime.now();
  DateTime? completedAt;
  DateTime? offlineExpiresAt;
  DateTime? refreshAfter;

  @ignore
  double get progress {
    if (status == DownloadStatus.completed) return 1;
    if (sizeBytes <= 0) return 0;
    return (downloadedBytes / sizeBytes).clamp(0.0, 1.0).toDouble();
  }

  @ignore
  bool get isCompleted => status == DownloadStatus.completed;

  @ignore
  bool get isActive =>
      status == DownloadStatus.queued ||
      status == DownloadStatus.running ||
      status == DownloadStatus.encrypting;

  @ignore
  bool get isPaused => status == DownloadStatus.paused;

  @ignore
  bool get isPdf {
    final ext = extension?.toLowerCase();
    final mime = mimeType?.toLowerCase();
    return ext == 'pdf' || mime == 'application/pdf';
  }

  @ignore
  bool get hasEncryptedPassword =>
      passwordCipherText != null &&
      passwordNonce != null &&
      passwordMac != null;

  @ignore
  bool get isProtectedVideo =>
      type == DownloadedMediaType.video &&
      serverDownloadId != null &&
      serverDownloadId!.isNotEmpty &&
      encryptionAlgorithm != null &&
      encryptionAlgorithm!.isNotEmpty &&
      nonceBase64 != null &&
      nonceBase64!.isNotEmpty &&
      hmacBase64 != null &&
      hmacBase64!.isNotEmpty &&
      filename?.toLowerCase() == 'video.venc';
}

enum DownloadedMediaType { video, file }

enum DownloadStatus {
  queued,
  running,
  paused,
  completed,
  failed,
  canceled,
  encrypting,
  expired,
}
