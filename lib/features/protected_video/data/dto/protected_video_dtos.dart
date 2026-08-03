class ApiEnvelope<T> {
  const ApiEnvelope({
    required this.success,
    required this.code,
    required this.message,
    required this.data,
    required this.serverTime,
  });

  final bool success;
  final String code;
  final String message;
  final T data;
  final DateTime serverTime;
}

DateTime _date(Object? value) {
  final parsed = DateTime.tryParse(value?.toString() ?? '');
  if (parsed == null) throw const FormatException('INVALID_SERVER_DATE');
  return parsed.toUtc();
}

DateTime? _nullableDate(Object? value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString())?.toUtc();
}

Map<String, dynamic> _map(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return value.map((key, item) => MapEntry(key.toString(), item));
  }
  throw const FormatException('INVALID_API_DATA');
}

class RegisteredDeviceDto {
  const RegisteredDeviceDto({
    required this.deviceId,
    required this.platform,
    required this.revoked,
    required this.lastSeenAt,
  });

  final String deviceId;
  final String platform;
  final bool revoked;
  final DateTime? lastSeenAt;

  factory RegisteredDeviceDto.fromEnvelope(Map<String, dynamic> json) {
    final data = _map(json['data']);
    return RegisteredDeviceDto(
      deviceId: data['device_id'].toString(),
      platform: data['platform'].toString(),
      revoked: data['revoked'] == true,
      lastSeenAt: _nullableDate(data['last_seen_at']),
    );
  }
}

class PlaySessionDto {
  const PlaySessionDto({
    required this.videoId,
    required this.playbackUrl,
    required this.expiresAt,
    required this.serverTime,
  });

  final int videoId;
  final Uri playbackUrl;
  final DateTime expiresAt;
  final DateTime serverTime;

  factory PlaySessionDto.fromEnvelope(Map<String, dynamic> json) {
    final data = _map(json['data']);
    return PlaySessionDto(
      videoId: int.parse(data['video_id'].toString()),
      playbackUrl: Uri.parse(data['playback_url'].toString()),
      expiresAt: _date(data['expires_at']),
      serverTime: _date(json['server_time']),
    );
  }
}

class OfflineDownloadDto {
  const OfflineDownloadDto({
    required this.downloadId,
    required this.video,
    required this.file,
    required this.license,
    required this.serverTime,
  });

  final String downloadId;
  final OfflineVideoDto video;
  final OfflineFileDto file;
  final OfflineLicenseDto license;
  final DateTime serverTime;

  factory OfflineDownloadDto.fromEnvelope(Map<String, dynamic> json) {
    final data = _map(json['data']);
    return OfflineDownloadDto(
      downloadId: data['download_id'].toString(),
      video: OfflineVideoDto.fromJson(_map(data['video'])),
      file: OfflineFileDto.fromJson(_map(data['file'])),
      license: OfflineLicenseDto.fromJson(_map(data['license'])),
      serverTime: _date(json['server_time']),
    );
  }
}

class OfflineVideoDto {
  const OfflineVideoDto({
    required this.id,
    required this.title,
    required this.durationSeconds,
    required this.posterUrl,
  });

  final int id;
  final String title;
  final int durationSeconds;
  final Uri? posterUrl;

  factory OfflineVideoDto.fromJson(Map<String, dynamic> json) {
    final poster = json['poster_url']?.toString();
    return OfflineVideoDto(
      id: int.parse(json['id'].toString()),
      title: json['title'].toString(),
      durationSeconds: int.tryParse(json['duration_seconds'].toString()) ?? 0,
      posterUrl: poster == null || poster.isEmpty ? null : Uri.tryParse(poster),
    );
  }
}

class OfflineFileDto {
  const OfflineFileDto({
    required this.url,
    required this.sizeBytes,
    required this.sha256,
    required this.mime,
    required this.expiresAt,
  });

  final Uri url;
  final int sizeBytes;
  final String sha256;
  final String mime;
  final DateTime expiresAt;

  factory OfflineFileDto.fromJson(Map<String, dynamic> json) {
    return OfflineFileDto(
      url: Uri.parse(json['url'].toString()),
      sizeBytes: int.parse(json['size_bytes'].toString()),
      sha256: json['sha256'].toString().toLowerCase(),
      mime: json['mime']?.toString() ?? 'video/mp4',
      expiresAt: _date(json['expires_at']),
    );
  }
}

class OfflineLicenseDto {
  const OfflineLicenseDto({
    required this.offlineExpiresAt,
    required this.refreshAfter,
    required this.canPlayOffline,
  });

  final DateTime offlineExpiresAt;
  final DateTime? refreshAfter;
  final bool canPlayOffline;

  factory OfflineLicenseDto.fromJson(Map<String, dynamic> json) {
    return OfflineLicenseDto(
      offlineExpiresAt: _date(json['offline_expires_at']),
      refreshAfter: _nullableDate(json['refresh_after']),
      canPlayOffline: json['can_play_offline'] == true,
    );
  }
}

class OfflineCompletionDto {
  const OfflineCompletionDto({
    required this.downloadId,
    required this.status,
    required this.completedAt,
    required this.offlineExpiresAt,
    required this.serverTime,
  });

  final String downloadId;
  final String status;
  final DateTime? completedAt;
  final DateTime offlineExpiresAt;
  final DateTime serverTime;

  factory OfflineCompletionDto.fromEnvelope(Map<String, dynamic> json) {
    final data = _map(json['data']);
    return OfflineCompletionDto(
      downloadId: data['download_id'].toString(),
      status: data['status'].toString(),
      completedAt: _nullableDate(data['completed_at']),
      offlineExpiresAt: _date(data['offline_expires_at']),
      serverTime: _date(json['server_time']),
    );
  }
}

class LicenseRefreshDto {
  const LicenseRefreshDto({
    required this.downloadId,
    required this.offlineExpiresAt,
    required this.refreshAfter,
    required this.revoked,
    required this.reason,
    required this.serverTime,
  });

  final String downloadId;
  final DateTime offlineExpiresAt;
  final DateTime? refreshAfter;
  final bool revoked;
  final String? reason;
  final DateTime serverTime;

  factory LicenseRefreshDto.fromEnvelope(Map<String, dynamic> json) {
    final data = _map(json['data']);
    return LicenseRefreshDto(
      downloadId: data['download_id'].toString(),
      offlineExpiresAt: _date(data['offline_expires_at']),
      refreshAfter: _nullableDate(data['refresh_after']),
      revoked: data['revoked'] == true,
      reason: data['reason']?.toString(),
      serverTime: _date(json['server_time']),
    );
  }
}
