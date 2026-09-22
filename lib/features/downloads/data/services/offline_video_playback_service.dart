import 'dart:convert';
import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../downloaded_media_validator.dart';
import '../models/downloaded_media_record.dart';
import '../security/offline_video_secret_store.dart';
import '../security/trusted_clock_service.dart';
import '../security/video_crypto_service.dart';
import '../source/downloads_local_data_source.dart';
import '../source/offline_downloads_remote_data_source.dart';

class OfflineVideoPlaybackFile {
  const OfflineVideoPlaybackFile({
    required this.path,
    required this.downloadId,
  });

  final String path;
  final String downloadId;
}

class OfflineVideoPlaybackException implements Exception {
  const OfflineVideoPlaybackException(this.messageKey);

  final String messageKey;

  @override
  String toString() => messageKey;
}

@lazySingleton
class OfflineVideoPlaybackService {
  OfflineVideoPlaybackService(
    this._localDataSource,
    this._secretStore,
    this._trustedClock,
    this._cryptoService,
    this._remoteDataSource,
  );

  final DownloadsLocalDataSource _localDataSource;
  final OfflineVideoSecretStore _secretStore;
  final TrustedClockService _trustedClock;
  final VideoCryptoService _cryptoService;
  final OfflineDownloadsRemoteDataSource _remoteDataSource;

  Future<OfflineVideoPlaybackFile> preparePlayback(
    DownloadedMediaRecord record,
  ) async {
    if (await _trustedClock.hasClockRollback()) {
      throw const OfflineVideoPlaybackException('downloads.clock_invalid');
    }

    if (!record.isProtectedVideo) {
      throw const OfflineVideoPlaybackException(legacyDownloadedVideoErrorKey);
    }
    if (record.licenseRevoked) {
      await _deleteRevoked(record);
      throw const OfflineVideoPlaybackException('downloads.offline_revoked');
    }

    await _refreshIfNeeded(record);
    if (await _trustedClock.isExpired(record.offlineExpiresAt)) {
      record.status = DownloadStatus.expired;
      await _localDataSource.put(record);
      throw const OfflineVideoPlaybackException('downloads.offline_expired');
    }

    final downloadId = record.serverDownloadId!;
    final secret = await _secretStore.read(downloadId);
    if (secret == null) {
      throw const OfflineVideoPlaybackException(
        'downloads.offline_key_missing',
      );
    }

    final encryptedPath = await _localDataSource.resolveLocalPath(record);
    if (encryptedPath == null) {
      throw const OfflineVideoPlaybackException(missingDownloadedFileErrorKey);
    }
    final encryptedFile = File(encryptedPath);
    if (!await encryptedFile.exists()) {
      await _localDataSource.markFailedAndDeleteLocalFile(
        record,
        errorMessage: missingDownloadedFileErrorKey,
      );
      throw const OfflineVideoPlaybackException(missingDownloadedFileErrorKey);
    }

    final hmac = record.hmacBase64;
    if (hmac == null ||
        !await _cryptoService.verifyHmac(
          file: encryptedFile,
          macKey: secret.macKey,
          expectedHmacBase64: hmac,
        )) {
      await _markCorrupted(record);
      throw const OfflineVideoPlaybackException(invalidDownloadedFileErrorKey);
    }

    final tempFile = await _cryptoService.decryptToTempFile(
      input: encryptedFile,
      encKey: secret.encKey,
      nonce: base64Decode(record.nonceBase64!),
      downloadId: downloadId,
    );
    return OfflineVideoPlaybackFile(
      path: tempFile.path,
      downloadId: downloadId,
    );
  }

  Future<void> clearTempPlaybackFiles({String? downloadId}) async {
    final tempDir = await getTemporaryDirectory();
    final playbackDir = Directory(p.join(tempDir.path, 'playback'));
    if (!await playbackDir.exists()) return;

    await for (final entity in playbackDir.list()) {
      if (entity is! File) continue;
      final name = p.basename(entity.path);
      if (!name.toLowerCase().endsWith('.mp4')) continue;
      if (downloadId != null && !name.startsWith('${_safe(downloadId)}_')) {
        continue;
      }
      try {
        await entity.delete();
      } on Object {
        // Best effort cleanup. The player may still have the file open.
      }
    }
  }

  Future<void> deleteTempPlaybackFile(String path) async {
    final file = File(path);
    if (!await file.exists()) return;
    try {
      await file.delete();
    } on Object {
      // Best effort cleanup. The OS may release the handle shortly.
    }
  }

  Future<void> _refreshIfNeeded(DownloadedMediaRecord record) async {
    final downloadId = record.serverDownloadId;
    if (downloadId == null || downloadId.isEmpty) return;
    if (!await _trustedClock.isRefreshDue(record.refreshAfter)) return;

    try {
      final refresh = await _remoteDataSource.refresh(downloadId);
      await _trustedClock.recordServerTime(refresh.serverTime);
      if (refresh.revoked) {
        await _deleteRevoked(record);
        throw const OfflineVideoPlaybackException('downloads.offline_revoked');
      }
      record
        ..offlineExpiresAt = refresh.offlineExpiresAt ?? record.offlineExpiresAt
        ..licenseRevoked = false
        ..status = DownloadStatus.completed;
      await _localDataSource.put(record);
    } on OfflineVideoPlaybackException {
      rethrow;
    } on Object {
      // Refresh is opportunistic; unexpired content can still play offline.
    }
  }

  Future<void> _markCorrupted(DownloadedMediaRecord record) async {
    final downloadId = record.serverDownloadId;
    if (downloadId != null && downloadId.isNotEmpty) {
      await _secretStore.delete(downloadId);
    }
    await _localDataSource.deleteProtectedVideoDirectory(record);
    record
      ..status = DownloadStatus.failed
      ..downloadedBytes = 0
      ..completedAt = null
      ..errorMessage = invalidDownloadedFileErrorKey;
    await _localDataSource.put(record);
  }

  Future<void> _deleteRevoked(DownloadedMediaRecord record) async {
    final downloadId = record.serverDownloadId;
    if (downloadId != null && downloadId.isNotEmpty) {
      await _secretStore.delete(downloadId);
    }
    await _localDataSource.deleteProtectedVideoDirectory(record);
    await _localDataSource.delete(record);
  }

  String _safe(String value) {
    final safe = value.replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_').trim();
    return safe.isEmpty ? 'download' : safe;
  }
}
