class OfflineDownloadSessionModel {
  const OfflineDownloadSessionModel({
    required this.downloadId,
    required this.video,
    required this.file,
    required this.license,
    this.serverTime,
  });

  final String downloadId;
  final OfflineDownloadVideoModel video;
  final OfflineDownloadFileModel file;
  final OfflineDownloadLicenseModel license;
  final DateTime? serverTime;

  factory OfflineDownloadSessionModel.fromJson(dynamic json) {
    final data = _dataMap(json);
    return OfflineDownloadSessionModel(
      downloadId:
          data['download_id']?.toString() ??
          data['downloadId']?.toString() ??
          '',
      video: OfflineDownloadVideoModel.fromJson(data['video']),
      file: OfflineDownloadFileModel.fromJson(data['file']),
      license: OfflineDownloadLicenseModel.fromJson(data['license']),
      serverTime: _asDateTime(data['server_time'] ?? data['serverTime']),
    );
  }
}

class OfflineDownloadVideoModel {
  const OfflineDownloadVideoModel({
    required this.id,
    this.title,
    this.durationSeconds = 0,
    this.posterUrl,
  });

  final String id;
  final String? title;
  final int durationSeconds;
  final String? posterUrl;

  factory OfflineDownloadVideoModel.fromJson(dynamic json) {
    final data = _asMap(json);
    return OfflineDownloadVideoModel(
      id: data['id']?.toString() ?? '',
      title: data['title']?.toString(),
      durationSeconds:
          _asInt(data['duration_seconds'] ?? data['durationSeconds']) ?? 0,
      posterUrl:
          data['poster_url']?.toString() ?? data['posterUrl']?.toString(),
    );
  }
}

class OfflineDownloadFileModel {
  const OfflineDownloadFileModel({
    required this.url,
    this.sizeBytes = 0,
    this.sha256,
    this.mime,
    this.expiresAt,
  });

  final String url;
  final int sizeBytes;
  final String? sha256;
  final String? mime;
  final DateTime? expiresAt;

  factory OfflineDownloadFileModel.fromJson(dynamic json) {
    final data = _asMap(json);
    return OfflineDownloadFileModel(
      url:
          data['url']?.toString() ??
          data['download_url']?.toString() ??
          data['downloadUrl']?.toString() ??
          '',
      sizeBytes: _asInt(data['size_bytes'] ?? data['sizeBytes']) ?? 0,
      sha256: data['sha256']?.toString() ?? data['checksum']?.toString(),
      mime: data['mime']?.toString() ?? data['mime_type']?.toString(),
      expiresAt: _asDateTime(data['expires_at'] ?? data['expiresAt']),
    );
  }
}

class OfflineDownloadLicenseModel {
  const OfflineDownloadLicenseModel({
    this.offlineExpiresAt,
    this.refreshAfter,
    this.canPlayOffline = true,
  });

  final DateTime? offlineExpiresAt;
  final DateTime? refreshAfter;
  final bool canPlayOffline;

  factory OfflineDownloadLicenseModel.fromJson(dynamic json) {
    final data = _asMap(json);
    return OfflineDownloadLicenseModel(
      offlineExpiresAt: _asDateTime(
        data['offline_expires_at'] ?? data['offlineExpiresAt'],
      ),
      refreshAfter: _asDateTime(data['refresh_after'] ?? data['refreshAfter']),
      canPlayOffline: _asBool(
        data['can_play_offline'] ?? data['canPlayOffline'] ?? true,
      ),
    );
  }
}

class OfflineLicenseRefreshModel {
  const OfflineLicenseRefreshModel({
    required this.downloadId,
    this.offlineExpiresAt,
    this.revoked = false,
    this.serverTime,
  });

  final String downloadId;
  final DateTime? offlineExpiresAt;
  final bool revoked;
  final DateTime? serverTime;

  factory OfflineLicenseRefreshModel.fromJson(dynamic json) {
    final data = _dataMap(json);
    return OfflineLicenseRefreshModel(
      downloadId:
          data['download_id']?.toString() ??
          data['downloadId']?.toString() ??
          '',
      offlineExpiresAt: _asDateTime(
        data['offline_expires_at'] ?? data['offlineExpiresAt'],
      ),
      revoked: _asBool(data['revoked']),
      serverTime: _asDateTime(data['server_time'] ?? data['serverTime']),
    );
  }
}

Map<String, dynamic> _dataMap(dynamic json) {
  final map = _asMap(json);
  final data = map['data'];
  return data is Map ? Map<String, dynamic>.from(data) : map;
}

Map<String, dynamic> _asMap(dynamic json) {
  if (json is Map<String, dynamic>) return json;
  if (json is Map) return Map<String, dynamic>.from(json);
  return const {};
}

int? _asInt(dynamic value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value == null) return null;
  return int.tryParse(value.toString());
}

bool _asBool(dynamic value) {
  if (value is bool) return value;
  if (value is num) return value != 0;
  final text = value?.toString().toLowerCase();
  return text == 'true' || text == '1' || text == 'yes';
}

DateTime? _asDateTime(dynamic value) {
  if (value is DateTime) return value;
  if (value == null) return null;
  return DateTime.tryParse(value.toString());
}
