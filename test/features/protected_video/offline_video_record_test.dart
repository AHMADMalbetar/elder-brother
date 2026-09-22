import 'package:elder_brother/features/protected_video/domain/offline_video_record.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('offline metadata round trips without storing a key', () {
    final record = OfflineVideoRecord(
      downloadId: 'download-1',
      videoId: 15,
      title: 'Lecture',
      encryptedPath: '/private/download-1.ev1',
      originalSha256: List<String>.filled(64, 'a').join(),
      encryptedSha256: List<String>.filled(64, 'b').join(),
      originalSizeBytes: 100,
      encryptedSizeBytes: 149,
      algorithm: 'AES-256-CTR+HMAC-SHA256',
      offlineExpiresAt: DateTime.utc(2026, 9),
      refreshAfter: DateTime.utc(2026, 8, 22),
      signedDownloadUrlExpiresAt: DateTime.utc(2026, 8, 2, 13, 15),
      serverTimeAtLastSync: DateTime.utc(2026, 8, 2),
      serverOffsetMilliseconds: 500,
      status: OfflineDownloadStatus.completed,
    );

    final json = record.toJson();
    final parsed = OfflineVideoRecord.fromJson(json);

    expect(parsed.downloadId, record.downloadId);
    expect(parsed.encryptedSha256, record.encryptedSha256);
    expect(
      parsed.signedDownloadUrlExpiresAt,
      record.signedDownloadUrlExpiresAt,
    );
    expect(parsed.isPlayable, isTrue);
    expect(json.keys.any((key) => key.contains('key')), isFalse);
  });
}
