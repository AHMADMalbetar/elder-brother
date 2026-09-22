abstract final class OfflineDownloadStatus {
  static const creatingLicense = 'creating_license';
  static const downloading = 'downloading';
  static const verifying = 'verifying';
  static const encrypting = 'encrypting';
  static const awaitingCompletionSync = 'awaiting_completion_sync';
  static const completed = 'completed';
  static const refreshing = 'refreshing';
  static const revoked = 'revoked';
  static const deleting = 'deleting';
  static const failed = 'failed';
}

class OfflineVideoRecord {
  const OfflineVideoRecord({
    required this.downloadId,
    required this.videoId,
    required this.title,
    required this.encryptedPath,
    required this.originalSha256,
    required this.originalSizeBytes,
    required this.algorithm,
    required this.offlineExpiresAt,
    required this.serverTimeAtLastSync,
    required this.serverOffsetMilliseconds,
    required this.status,
    this.posterUrl,
    this.encryptedSha256,
    this.encryptedSizeBytes,
    this.refreshAfter,
    this.signedDownloadUrlExpiresAt,
    this.revokeReason,
    this.lastError,
    this.completedAt,
    this.pendingServerDelete = false,
  });

  final String downloadId;
  final int videoId;
  final String title;
  final String? posterUrl;
  final String encryptedPath;
  final String originalSha256;
  final String? encryptedSha256;
  final int originalSizeBytes;
  final int? encryptedSizeBytes;
  final String algorithm;
  final DateTime offlineExpiresAt;
  final DateTime? refreshAfter;
  final DateTime? signedDownloadUrlExpiresAt;
  final DateTime serverTimeAtLastSync;
  final int serverOffsetMilliseconds;
  final String status;
  final String? revokeReason;
  final String? lastError;
  final DateTime? completedAt;
  final bool pendingServerDelete;

  bool get isPlayable =>
      status == OfflineDownloadStatus.completed && revokeReason == null;

  static const Object _unset = Object();

  OfflineVideoRecord copyWith({
    String? title,
    Object? posterUrl = _unset,
    String? encryptedPath,
    String? originalSha256,
    Object? encryptedSha256 = _unset,
    int? originalSizeBytes,
    Object? encryptedSizeBytes = _unset,
    String? algorithm,
    DateTime? offlineExpiresAt,
    Object? refreshAfter = _unset,
    Object? signedDownloadUrlExpiresAt = _unset,
    DateTime? serverTimeAtLastSync,
    int? serverOffsetMilliseconds,
    String? status,
    Object? revokeReason = _unset,
    Object? lastError = _unset,
    Object? completedAt = _unset,
    bool? pendingServerDelete,
  }) {
    return OfflineVideoRecord(
      downloadId: downloadId,
      videoId: videoId,
      title: title ?? this.title,
      posterUrl: identical(posterUrl, _unset)
          ? this.posterUrl
          : posterUrl as String?,
      encryptedPath: encryptedPath ?? this.encryptedPath,
      originalSha256: originalSha256 ?? this.originalSha256,
      encryptedSha256: identical(encryptedSha256, _unset)
          ? this.encryptedSha256
          : encryptedSha256 as String?,
      originalSizeBytes: originalSizeBytes ?? this.originalSizeBytes,
      encryptedSizeBytes: identical(encryptedSizeBytes, _unset)
          ? this.encryptedSizeBytes
          : encryptedSizeBytes as int?,
      algorithm: algorithm ?? this.algorithm,
      offlineExpiresAt: offlineExpiresAt ?? this.offlineExpiresAt,
      refreshAfter: identical(refreshAfter, _unset)
          ? this.refreshAfter
          : refreshAfter as DateTime?,
      signedDownloadUrlExpiresAt:
          identical(signedDownloadUrlExpiresAt, _unset)
              ? this.signedDownloadUrlExpiresAt
              : signedDownloadUrlExpiresAt as DateTime?,
      serverTimeAtLastSync: serverTimeAtLastSync ?? this.serverTimeAtLastSync,
      serverOffsetMilliseconds:
          serverOffsetMilliseconds ?? this.serverOffsetMilliseconds,
      status: status ?? this.status,
      revokeReason: identical(revokeReason, _unset)
          ? this.revokeReason
          : revokeReason as String?,
      lastError: identical(lastError, _unset)
          ? this.lastError
          : lastError as String?,
      completedAt: identical(completedAt, _unset)
          ? this.completedAt
          : completedAt as DateTime?,
      pendingServerDelete: pendingServerDelete ?? this.pendingServerDelete,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
        'download_id': downloadId,
        'video_id': videoId,
        'title': title,
        'poster_url': posterUrl,
        'encrypted_path': encryptedPath,
        'original_sha256': originalSha256,
        'encrypted_sha256': encryptedSha256,
        'original_size_bytes': originalSizeBytes,
        'encrypted_size_bytes': encryptedSizeBytes,
        'algorithm': algorithm,
        'offline_expires_at': offlineExpiresAt.toUtc().toIso8601String(),
        'refresh_after': refreshAfter?.toUtc().toIso8601String(),
        'signed_download_url_expires_at':
            signedDownloadUrlExpiresAt?.toUtc().toIso8601String(),
        'server_time_at_last_sync':
            serverTimeAtLastSync.toUtc().toIso8601String(),
        'server_offset_ms': serverOffsetMilliseconds,
        'status': status,
        'revoke_reason': revokeReason,
        'last_error': lastError,
        'completed_at': completedAt?.toUtc().toIso8601String(),
        'pending_server_delete': pendingServerDelete,
      };

  factory OfflineVideoRecord.fromJson(Map<String, dynamic> json) {
    DateTime requiredDate(String key) {
      final value = DateTime.tryParse(json[key]?.toString() ?? '');
      if (value == null) throw FormatException('Invalid $key');
      return value.toUtc();
    }

    DateTime? nullableDate(String key) {
      final raw = json[key]?.toString();
      return raw == null ? null : DateTime.tryParse(raw)?.toUtc();
    }

    return OfflineVideoRecord(
      downloadId: json['download_id'].toString(),
      videoId: int.parse(json['video_id'].toString()),
      title: json['title'].toString(),
      posterUrl: json['poster_url']?.toString(),
      encryptedPath: json['encrypted_path'].toString(),
      originalSha256: json['original_sha256'].toString(),
      encryptedSha256: json['encrypted_sha256']?.toString(),
      originalSizeBytes: int.parse(json['original_size_bytes'].toString()),
      encryptedSizeBytes: json['encrypted_size_bytes'] == null
          ? null
          : int.tryParse(json['encrypted_size_bytes'].toString()),
      algorithm: json['algorithm'].toString(),
      offlineExpiresAt: requiredDate('offline_expires_at'),
      refreshAfter: nullableDate('refresh_after'),
      signedDownloadUrlExpiresAt:
          nullableDate('signed_download_url_expires_at'),
      serverTimeAtLastSync: requiredDate('server_time_at_last_sync'),
      serverOffsetMilliseconds:
          int.tryParse(json['server_offset_ms'].toString()) ?? 0,
      status: json['status'].toString(),
      revokeReason: json['revoke_reason']?.toString(),
      lastError: json['last_error']?.toString(),
      completedAt: nullableDate('completed_at'),
      pendingServerDelete: json['pending_server_delete'] == true,
    );
  }
}
