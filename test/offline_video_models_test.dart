import 'package:elder_brother/features/courses/data/models/course_details_model.dart';
import 'package:elder_brother/features/downloads/data/models/offline_video_models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses offline download session contract', () {
    final session = OfflineDownloadSessionModel.fromJson({
      'data': {
        'download_id': 'download-uuid',
        'video': {
          'id': 'video-uuid',
          'title': 'Video title',
          'duration_seconds': 640,
          'poster_url': 'https://example.com/poster.jpg',
        },
        'file': {
          'url': 'https://example.com/video.mp4',
          'size_bytes': 104857600,
          'sha256': 'plain-sha',
          'mime': 'video/mp4',
          'expires_at': '2026-08-02T13:15:00Z',
        },
        'license': {
          'offline_expires_at': '2026-09-01T00:00:00Z',
          'refresh_after': '2026-08-20T00:00:00Z',
          'can_play_offline': true,
        },
        'server_time': '2026-08-02T13:00:00Z',
      },
    });

    expect(session.downloadId, 'download-uuid');
    expect(session.video.title, 'Video title');
    expect(session.file.url, 'https://example.com/video.mp4');
    expect(session.file.sizeBytes, 104857600);
    expect(session.file.sha256, 'plain-sha');
    expect(session.license.canPlayOffline, isTrue);
    expect(session.license.offlineExpiresAt?.toUtc().year, 2026);
    expect(session.serverTime?.toUtc().minute, 0);
  });

  test('parses refresh and play-session server times', () {
    final refresh = OfflineLicenseRefreshModel.fromJson({
      'download_id': 'download-uuid',
      'offline_expires_at': '2026-09-15T00:00:00Z',
      'revoked': false,
      'server_time': '2026-08-15T09:00:00Z',
    });
    final playback = PlaybackUrlModel.fromJson({
      'playback_url': 'https://example.com/signed.mp4',
      'expires_at': '2026-08-02T13:15:00Z',
      'server_time': '2026-08-02T13:00:00Z',
      'format': 'mp4',
    });

    expect(refresh.downloadId, 'download-uuid');
    expect(refresh.revoked, isFalse);
    expect(refresh.offlineExpiresAt?.toUtc().day, 15);
    expect(playback.streamUrl, 'https://example.com/signed.mp4');
    expect(playback.serverTime?.toUtc().hour, 13);
  });
}
