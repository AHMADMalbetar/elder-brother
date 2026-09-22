import 'dart:io';

import 'package:common_package/common_package.dart';
import 'package:flutter/foundation.dart';

import '../../../core/app_config.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/server_clock.dart';
import '../../../core/security/installation_id_store.dart';
import '../../../core/security/offline_key_store.dart';
import '../../../core/security/offline_video_cipher.dart';
import '../../../core/storage/offline_video_paths.dart';
import '../data/api/protected_video_api.dart';
import '../data/dto/protected_video_dtos.dart';
import '../data/local/offline_download_local_store.dart';
import '../domain/offline_video_record.dart';
import '../playback/offline_range_server.dart';
import 'file_integrity.dart';
import 'signed_file_downloader.dart';

class OfflineDownloadManager extends ChangeNotifier {
  OfflineDownloadManager({
    required this.api,
    required this.installationIdStore,
    required this.serverClock,
    required this.downloader,
    required this.paths,
    required this.cipher,
    required this.keyStore,
    required this.localStore,
    required this.rangeServer,
  });

  final ProtectedVideoApi api;
  final InstallationIdStore installationIdStore;
  final ServerClock serverClock;
  final SignedFileDownloader downloader;
  final OfflineVideoPaths paths;
  final OfflineVideoCipher cipher;
  final OfflineKeyStore keyStore;
  final OfflineDownloadLocalStore localStore;
  final OfflineRangeServer rangeServer;

  final Map<int, double> _videoProgress = <int, double>{};
  final Set<int> _activeVideoIds = <int>{};
  final Map<String, OfflinePlaybackSession> _activePlaybackSessions =
      <String, OfflinePlaybackSession>{};

  double? progressForVideo(int videoId) => _videoProgress[videoId];
  bool isDownloadingVideo(int videoId) => _activeVideoIds.contains(videoId);

  String get platform {
    if (Platform.isAndroid) return 'android';
    if (Platform.isIOS) return 'ios';
    throw UnsupportedError('Protected video is supported on Android and iOS');
  }

  Future<String> registerCurrentDevice() async {
    final deviceId = await installationIdStore.getOrCreate();
    try {
      await api.registerDevice(
        deviceId: deviceId,
        platform: platform,
        appVersion: AppConfig.appVersion,
        fcmToken: SharedPreferencesHelper.getData(key: 'fcm_token')?.toString(),
        notificationsEnabled:
            SharedPreferencesHelper.getData(key: 'notifications_enabled') ==
            true,
      );
      return deviceId;
    } on ApiException catch (error) {
      final reason = error.reason?.toLowerCase();
      if (reason == 'device_revoked' || reason == 'account_disabled') {
        await _deleteRevokedContent('', reason: reason);
      }
      rethrow;
    }
  }

  Future<PlaySessionDto> createOnlineSession(int videoId) {
    return api.createPlaySession(videoId);
  }

  Future<void> synchronize() async {
    await serverClock.load();
    await recoverInterruptedDownloads();
    try {
      await registerCurrentDevice();
      await retryPendingCompletions();
      await retryPendingDeletions();
      await refreshDueLicenses();
    } catch (_) {
      // App startup/resume sync is best-effort. Explicit user actions surface errors.
    }
  }

  Future<OfflineVideoRecord> download({required int videoId}) async {
    if (_activeVideoIds.contains(videoId)) {
      throw StateError('DOWNLOAD_ALREADY_RUNNING');
    }
    final existing = await localStore.findCompletedByVideoId(videoId);
    if (existing != null) return existing;

    _activeVideoIds.add(videoId);
    _videoProgress[videoId] = 0;
    notifyListeners();

    OfflineDownloadDto? dto;
    File? plainFile;
    File? encryptedFile;
    var encryptedReady = false;
    var keyStored = false;
    var plainDeleted = false;

    try {
      final deviceId = await registerCurrentDevice();
      dto = await _createLicenseWithRegisteredDeviceRetry(
        videoId: videoId,
        deviceId: deviceId,
      );
      plainFile = await paths.temporaryPlainFile(dto.downloadId);
      encryptedFile = await paths.encryptedFile(dto.downloadId);

      var record = OfflineVideoRecord(
        downloadId: dto.downloadId,
        videoId: dto.video.id,
        title: dto.video.title,
        posterUrl: dto.video.posterUrl?.toString(),
        encryptedPath: encryptedFile.path,
        originalSha256: dto.file.sha256,
        originalSizeBytes: dto.file.sizeBytes,
        algorithm: OfflineVideoCipher.algorithmLabel,
        offlineExpiresAt: dto.license.offlineExpiresAt,
        refreshAfter: dto.license.refreshAfter,
        signedDownloadUrlExpiresAt: dto.file.expiresAt,
        serverTimeAtLastSync: dto.serverTime,
        serverOffsetMilliseconds: serverClock.offset.inMilliseconds,
        status: OfflineDownloadStatus.downloading,
      );
      await localStore.upsert(record);
      notifyListeners();

      await downloader.download(
        signedUrl: dto.file.url,
        destination: plainFile,
        expectedBytes: dto.file.sizeBytes,
        onProgress: (received, total) {
          final divisor = total > 0 ? total : dto!.file.sizeBytes;
          _videoProgress[videoId] = divisor <= 0
              ? 0
              : (received / divisor).clamp(0.0, 1.0).toDouble();
          notifyListeners();
        },
      );

      await localStore.update(
        dto.downloadId,
        (current) => current.copyWith(status: OfflineDownloadStatus.verifying),
      );
      notifyListeners();
      await verifyOriginalFile(
        file: plainFile,
        expectedSize: dto.file.sizeBytes,
        expectedSha256: dto.file.sha256,
      );

      await localStore.update(
        dto.downloadId,
        (current) => current.copyWith(status: OfflineDownloadStatus.encrypting),
      );
      notifyListeners();
      final encryption = await cipher.encrypt(
        plainFile: plainFile,
        encryptedFile: encryptedFile,
      );
      encryptedReady = true;
      await keyStore.write(dto.downloadId, encryption.keyBytes);
      keyStored = true;

      if (await plainFile.exists()) await plainFile.delete();
      plainDeleted = true;
      final encryptedSize = await encryptedFile.length();
      final encryptedSha256 = await sha256File(encryptedFile);
      record = record.copyWith(
        encryptedSizeBytes: encryptedSize,
        encryptedSha256: encryptedSha256,
        algorithm: encryption.algorithm,
        status: OfflineDownloadStatus.awaitingCompletionSync,
        lastError: null,
      );
      await localStore.upsert(record);
      notifyListeners();

      final completed = await api.completeOfflineDownload(
        downloadId: dto.downloadId,
        encryptedSizeBytes: encryptedSize,
        encryptedSha256: encryptedSha256,
        algorithm: encryption.algorithm,
      );
      record = record.copyWith(
        status: OfflineDownloadStatus.completed,
        offlineExpiresAt: completed.offlineExpiresAt,
        serverTimeAtLastSync: completed.serverTime,
        serverOffsetMilliseconds: serverClock.offset.inMilliseconds,
        completedAt: completed.completedAt ?? completed.serverTime,
        lastError: null,
      );
      await localStore.upsert(record);
      _videoProgress[videoId] = 1;
      notifyListeners();
      return record;
    } catch (error, stackTrace) {
      if (plainFile != null) await _safeDeleteFile(plainFile);

      if (dto != null) {
        if (encryptedReady && keyStored && plainDeleted) {
          if (error is ApiException && error.isPermanentRevocation) {
            await _deleteRevokedContent(dto.downloadId, reason: error.reason);
          } else {
            await localStore.update(
              dto.downloadId,
              (current) => current.copyWith(
                status: OfflineDownloadStatus.awaitingCompletionSync,
                lastError: error.toString(),
              ),
            );
          }
        } else {
          if (encryptedFile != null) await _safeDeleteFile(encryptedFile);
          await keyStore.delete(dto.downloadId);
          await localStore.update(
            dto.downloadId,
            (current) => current.copyWith(
              status: OfflineDownloadStatus.failed,
              lastError: error.toString(),
            ),
          );
        }
      }
      notifyListeners();
      Error.throwWithStackTrace(error, stackTrace);
    } finally {
      _activeVideoIds.remove(videoId);
      _videoProgress.remove(videoId);
      notifyListeners();
    }
  }

  Future<OfflineDownloadDto> _createLicenseWithRegisteredDeviceRetry({
    required int videoId,
    required String deviceId,
  }) async {
    try {
      return await api.createOfflineDownload(
        videoId: videoId,
        deviceId: deviceId,
        platform: platform,
        appVersion: AppConfig.appVersion,
      );
    } on ApiException catch (error) {
      if (error.reason != 'DEVICE_NOT_REGISTERED') rethrow;
      await registerCurrentDevice();
      return api.createOfflineDownload(
        videoId: videoId,
        deviceId: deviceId,
        platform: platform,
        appVersion: AppConfig.appVersion,
      );
    }
  }

  Future<void> retryPendingCompletions() async {
    final records = await localStore.all();
    for (final record in records) {
      if (record.status != OfflineDownloadStatus.awaitingCompletionSync ||
          record.encryptedSizeBytes == null ||
          record.encryptedSha256 == null) {
        continue;
      }
      try {
        final completed = await api.completeOfflineDownload(
          downloadId: record.downloadId,
          encryptedSizeBytes: record.encryptedSizeBytes!,
          encryptedSha256: record.encryptedSha256!,
          algorithm: record.algorithm,
        );
        await localStore.upsert(
          record.copyWith(
            status: OfflineDownloadStatus.completed,
            offlineExpiresAt: completed.offlineExpiresAt,
            serverTimeAtLastSync: completed.serverTime,
            serverOffsetMilliseconds: serverClock.offset.inMilliseconds,
            completedAt: completed.completedAt ?? completed.serverTime,
            lastError: null,
          ),
        );
      } on ApiException catch (error) {
        if (error.isPermanentRevocation) {
          await _deleteRevokedContent(record.downloadId, reason: error.reason);
        } else {
          await localStore.upsert(record.copyWith(lastError: error.toString()));
        }
      }
    }
    notifyListeners();
  }

  Future<void> refreshDueLicenses() async {
    final records = await localStore.all();
    final trustedNow = serverClock.now();
    for (final record in records) {
      if (record.status != OfflineDownloadStatus.completed) continue;
      final due =
          record.refreshAfter == null ||
          !trustedNow.isBefore(record.refreshAfter!);
      if (!due) continue;
      try {
        await _refreshOne(record);
      } catch (_) {
        // Keep the current local expiry after a refresh network failure.
      }
    }
    notifyListeners();
  }

  Future<OfflineVideoRecord> _refreshOne(OfflineVideoRecord record) async {
    await localStore.upsert(
      record.copyWith(status: OfflineDownloadStatus.refreshing),
    );
    try {
      final refreshed = await api.refreshOfflineDownload(record.downloadId);
      if (refreshed.revoked) {
        await _deleteRevokedContent(
          record.downloadId,
          reason: refreshed.reason,
        );
        return (await localStore.find(record.downloadId))!;
      }
      final updated = record.copyWith(
        status: OfflineDownloadStatus.completed,
        offlineExpiresAt: refreshed.offlineExpiresAt,
        refreshAfter: refreshed.refreshAfter,
        serverTimeAtLastSync: refreshed.serverTime,
        serverOffsetMilliseconds: serverClock.offset.inMilliseconds,
        revokeReason: null,
        lastError: null,
      );
      await localStore.upsert(updated);
      return updated;
    } catch (error) {
      if (error is ApiException && error.isPermanentRevocation) {
        await _deleteRevokedContent(record.downloadId, reason: error.reason);
        return (await localStore.find(record.downloadId))!;
      }
      final restored = record.copyWith(
        status: OfflineDownloadStatus.completed,
        lastError: error.toString(),
      );
      await localStore.upsert(restored);
      rethrow;
    }
  }

  Future<void> recoverInterruptedDownloads() async {
    final records = await localStore.all();
    const interrupted = <String>{
      OfflineDownloadStatus.downloading,
      OfflineDownloadStatus.verifying,
      OfflineDownloadStatus.encrypting,
    };
    for (final record in records) {
      if (!interrupted.contains(record.status)) continue;
      final plain = await paths.temporaryPlainFile(record.downloadId);
      await _safeDeleteFile(plain);
      final encrypted = File(record.encryptedPath);
      await _safeDeleteFile(encrypted);
      await keyStore.delete(record.downloadId);
      await localStore.upsert(
        record.copyWith(
          status: OfflineDownloadStatus.failed,
          lastError: 'INTERRUPTED_DOWNLOAD_CLEANED',
        ),
      );
    }
    notifyListeners();
  }

  Future<OfflinePlaybackSession> openOfflinePlayback(String downloadId) async {
    await serverClock.load();
    final foundRecord = await localStore.find(downloadId);
    if (foundRecord == null) {
      throw StateError('OFFLINE_DOWNLOAD_NOT_FOUND_LOCALLY');
    }
    var record = foundRecord;

    final due =
        record.refreshAfter == null ||
        !serverClock.now().isBefore(record.refreshAfter!);
    if (due && record.status == OfflineDownloadStatus.completed) {
      try {
        record = await _refreshOne(record);
      } catch (_) {
        record = (await localStore.find(downloadId)) ?? record;
      }
    }

    if (record.status != OfflineDownloadStatus.completed ||
        record.revokeReason != null) {
      throw StateError('OFFLINE_DOWNLOAD_REVOKED');
    }
    if (!serverClock.now().isBefore(record.offlineExpiresAt)) {
      throw StateError('OFFLINE_LICENSE_EXPIRED');
    }

    final file = File(record.encryptedPath);
    if (!await file.exists()) throw StateError('OFFLINE_FILE_MISSING');
    final key = await keyStore.read(record.downloadId);
    if (key == null || key.isEmpty) throw StateError('OFFLINE_KEY_MISSING');
    if (record.encryptedSha256 != null) {
      final actual = await sha256File(file);
      if (actual != record.encryptedSha256!.toLowerCase()) {
        throw StateError('ENCRYPTED_FILE_SHA256_MISMATCH');
      }
    }
    final session = await rangeServer.open(encryptedFile: file, keyBytes: key);
    _activePlaybackSessions[downloadId] = session;
    session.onClosed = () async {
      if (identical(_activePlaybackSessions[downloadId], session)) {
        _activePlaybackSessions.remove(downloadId);
      }
    };
    return session;
  }

  Future<void> deleteByUser(String downloadId) async {
    final record = await localStore.find(downloadId);
    if (record == null) return;
    await _deleteLocalFileAndKey(record);
    await localStore.upsert(
      record.copyWith(
        status: OfflineDownloadStatus.deleting,
        revokeReason: 'user_deleted',
        pendingServerDelete: true,
      ),
    );
    notifyListeners();
    try {
      await api.deleteOfflineDownload(downloadId);
      await localStore.remove(downloadId);
    } catch (error) {
      await localStore.update(
        downloadId,
        (current) => current.copyWith(
          pendingServerDelete: true,
          lastError: error.toString(),
        ),
      );
    }
    notifyListeners();
  }

  Future<void> retryPendingDeletions() async {
    final records = await localStore.all();
    for (final record in records) {
      if (!record.pendingServerDelete) continue;
      try {
        await api.deleteOfflineDownload(record.downloadId);
        await localStore.remove(record.downloadId);
      } catch (error) {
        await localStore.upsert(record.copyWith(lastError: error.toString()));
      }
    }
    notifyListeners();
  }

  Future<void> _deleteRevokedContent(
    String downloadId, {
    required String? reason,
  }) async {
    final normalized = reason?.toLowerCase();
    if (normalized == 'device_revoked' || normalized == 'account_disabled') {
      final records = await localStore.all();
      for (final record in records) {
        await _deleteLocalFileAndKey(record);
        await localStore.upsert(
          record.copyWith(
            status: OfflineDownloadStatus.revoked,
            revokeReason: normalized,
            lastError: null,
          ),
        );
      }
      return;
    }

    final record = await localStore.find(downloadId);
    if (record == null) return;
    await _deleteLocalFileAndKey(record);
    await localStore.upsert(
      record.copyWith(
        status: OfflineDownloadStatus.revoked,
        revokeReason: normalized ?? 'revoked',
        lastError: null,
      ),
    );
  }

  Future<void> _deleteLocalFileAndKey(OfflineVideoRecord record) async {
    final session = _activePlaybackSessions.remove(record.downloadId);
    if (session != null) await session.close();
    final file = File(record.encryptedPath);
    if (await file.exists()) await file.delete();
    await keyStore.delete(record.downloadId);
  }

  Future<void> _safeDeleteFile(File file) async {
    try {
      if (await file.exists()) await file.delete();
    } catch (_) {}
  }
}
