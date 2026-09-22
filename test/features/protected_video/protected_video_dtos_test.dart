import 'package:elder_brother/features/protected_video/data/dto/protected_video_dtos.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses offline download contract envelope', () {
    final dto = OfflineDownloadDto.fromEnvelope(<String, dynamic>{
      'success': true,
      'code': 'OFFLINE_DOWNLOAD_CREATED',
      'message': 'ok',
      'server_time': '2026-08-02T13:00:00+00:00',
      'data': <String, dynamic>{
        'download_id': 'download-1',
        'video': <String, dynamic>{
          'id': 15,
          'title': 'Lecture',
          'duration_seconds': 640,
          'poster_url': null,
        },
        'file': <String, dynamic>{
          'url': 'https://example.test/signed',
          'size_bytes': 1024,
          'sha256': List<String>.filled(64, 'a').join(),
          'mime': 'video/mp4',
          'expires_at': '2026-08-02T13:15:00+00:00',
        },
        'license': <String, dynamic>{
          'offline_expires_at': '2026-09-01T13:00:00+00:00',
          'refresh_after': '2026-08-22T13:00:00+00:00',
          'can_play_offline': true,
        },
      },
    });

    expect(dto.downloadId, 'download-1');
    expect(dto.video.id, 15);
    expect(dto.file.sizeBytes, 1024);
    expect(dto.license.canPlayOffline, isTrue);
    expect(dto.serverTime.isUtc, isTrue);
  });

  test('parses revoked refresh as a successful response', () {
    final dto = LicenseRefreshDto.fromEnvelope(<String, dynamic>{
      'success': true,
      'code': 'OFFLINE_LICENSE_REFRESHED',
      'message': 'ok',
      'server_time': '2026-08-15T09:00:00+00:00',
      'data': <String, dynamic>{
        'download_id': 'download-1',
        'offline_expires_at': '2026-09-01T13:00:00+00:00',
        'refresh_after': '2026-08-22T13:00:00+00:00',
        'revoked': true,
        'reason': 'subscription_expired',
      },
    });

    expect(dto.revoked, isTrue);
    expect(dto.reason, 'subscription_expired');
  });
}
