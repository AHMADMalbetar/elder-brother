import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;

import '../../../../core/device/device_identity_service.dart';
import '../../../../core/device/device_registration_service.dart';
import '../../../../core/network/media_request_headers.dart';
import '../../../courses/data/models/course_details_model.dart';
import '../../../courses/domain/usecases/get_file_download_url_use_case.dart';
import '../download_error_sanitizer.dart';
import '../downloaded_media_validator.dart';
import '../models/downloaded_media_record.dart';
import '../models/offline_video_models.dart';
import '../security/offline_video_secret_store.dart';
import '../security/pdf_password_cipher.dart';
import '../security/trusted_clock_service.dart';
import '../security/video_crypto_service.dart';
import '../source/downloads_local_data_source.dart';
import '../source/offline_downloads_remote_data_source.dart';

@lazySingleton
class DownloadQueueService {
  DownloadQueueService(
    this._localDataSource,
    this._passwordCipher,
    this._videoCryptoService,
    this._videoSecretStore,
    this._trustedClock,
    this._deviceIdentityService,
    this._deviceRegistrationService,
    this._offlineDownloadsRemoteDataSource,
    this._getFileDownloadUrlUseCase,
  );

  static const _group = 'course-media';
  static const _baseDirectoryName = 'applicationSupport';
  static const _temporaryBaseDirectoryName = 'temporary';
  static const _downloadUrlUnavailableKey = 'downloads.url_unavailable';
  static const _downloadProbeTimeout = Duration(seconds: 8);
  static const _protectedVideoDirectory = 'offline_videos';
  static const _plainVideoDownloadDirectory =
      'elder_brother_media/video_plain_downloads';

  final DownloadsLocalDataSource _localDataSource;
  final PdfPasswordCipher _passwordCipher;
  final VideoCryptoService _videoCryptoService;
  final OfflineVideoSecretStore _videoSecretStore;
  final TrustedClockService _trustedClock;
  final DeviceIdentityService _deviceIdentityService;
  final DeviceRegistrationService _deviceRegistrationService;
  final OfflineDownloadsRemoteDataSource _offlineDownloadsRemoteDataSource;
  final GetFileDownloadUrlUseCase _getFileDownloadUrlUseCase;
  final FileDownloader _downloader = FileDownloader();

  StreamSubscription<TaskUpdate>? _updatesSubscription;
  bool _started = false;

  bool get isSupportedPlatform =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  Future<void> start() async {
    if (_started) return;
    _started = true;
    if (!isSupportedPlatform) return;
    _configureNotifications();
    _updatesSubscription = _downloader.updates.listen(_handleUpdate);
    await _localDataSource.repairMissingCompletedFiles();
    await _repairValidFailedDownloads();
    await _ackPendingCompletions();
    await _refreshDueOfflineLicenses();
    await _downloader.start(autoCleanDatabase: true);
  }

  Future<DownloadedMediaRecord> enqueueVideo({
    required int courseId,
    String? courseTitle,
    required CourseVideoModel video,
  }) async {
    if (!isSupportedPlatform) {
      return _unsupportedRecord(
        mediaKey: DownloadsLocalDataSource.videoKey(video.id),
        remoteId: video.id,
        courseId: courseId,
        title: video.title,
        type: DownloadedMediaType.video,
      );
    }
    final mediaKey = DownloadsLocalDataSource.videoKey(video.id);
    final completed = await _localDataSource.getCompletedVideo(video.id);
    if (completed != null) return completed;

    final existing = await _localDataSource.getByMediaKey(mediaKey);
    if (existing != null && existing.isActive) return existing;

    final record = existing ?? DownloadedMediaRecord();
    record
      ..mediaKey = mediaKey
      ..remoteId = video.id
      ..courseId = courseId
      ..courseTitle = courseTitle
      ..title = video.title
      ..lessonLabel = video.lessonLabel
      ..type = DownloadedMediaType.video
      ..durationSeconds = video.durationSeconds
      ..lastPositionSeconds = video.lastPositionSeconds
      ..refreshAttempts = 0;

    return _createAndEnqueueProtectedVideo(record);
  }

  Future<DownloadedMediaRecord> enqueueFile({
    required int courseId,
    String? courseTitle,
    required CourseFileModel file,
    required DownloadUrlModel authorization,
  }) async {
    if (!isSupportedPlatform) {
      return _unsupportedRecord(
        mediaKey: DownloadsLocalDataSource.fileKey(file.id),
        remoteId: file.id,
        courseId: courseId,
        title: file.title ?? file.originalName,
        type: DownloadedMediaType.file,
      );
    }
    final mediaKey = DownloadsLocalDataSource.fileKey(file.id);
    final existing = await _localDataSource.getByMediaKey(mediaKey);
    if (existing != null &&
        existing.status == DownloadStatus.completed &&
        await _localDataSource.fileExists(existing)) {
      return existing;
    }
    if (existing != null && existing.isActive) return existing;

    final record = existing ?? DownloadedMediaRecord();
    final encryptedPassword = await _passwordCipher.encrypt(
      authorization.password ?? file.password,
      mediaKey: mediaKey,
    );
    record
      ..mediaKey = mediaKey
      ..remoteId = file.id
      ..courseId = courseId
      ..courseTitle = courseTitle
      ..title = file.title
      ..originalName = file.originalName
      ..type = DownloadedMediaType.file
      ..extension =
          authorization.extension ??
          _extensionFromFilename(authorization.fileName) ??
          file.extension
      ..mimeType = authorization.mimeType ?? file.mimeType
      ..sizeBytes = authorization.sizeBytes == 0
          ? file.sizeBytes
          : authorization.sizeBytes
      ..passwordCipherText = encryptedPassword?.cipherText
      ..passwordNonce = encryptedPassword?.nonce
      ..passwordMac = encryptedPassword?.mac
      ..passwordVersion = encryptedPassword?.version ?? record.passwordVersion
      ..refreshAttempts = 0;

    return _enqueue(record, authorization);
  }

  Future<DownloadedMediaRecord> retry(DownloadedMediaRecord record) async {
    if (!isSupportedPlatform) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage = 'Downloads are supported on Android and iOS only.';
      await _localDataSource.put(record);
      return record;
    }

    if (record.type == DownloadedMediaType.video) {
      record.refreshAttempts += 1;
      await _localDataSource.put(record);
      return _createAndEnqueueProtectedVideo(record);
    }

    if (record.refreshAttempts >= 1) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage =
            'Signed download URL expired. Please reopen the course.'
        ..updatedAt = DateTime.now();
      await _localDataSource.put(record);
      return record;
    }

    record.refreshAttempts += 1;
    await _localDataSource.put(record);

    final result = await _getFileDownloadUrlUseCase(
      GetFileDownloadUrlParams(fileId: record.remoteId),
    );
    return result.fold((failure) async {
      record
        ..status = DownloadStatus.failed
        ..errorMessage = failure.message;
      await _localDataSource.put(record);
      return record;
    }, (authorization) => _enqueue(record, authorization));
  }

  Future<bool> pause(DownloadedMediaRecord record) async {
    if (!isSupportedPlatform) return false;
    final taskId = record.taskId;
    if (taskId == null) return false;
    final task = await _downloader.taskForId(taskId);
    if (task is! DownloadTask) return false;
    final paused = await _downloader.pause(task);
    if (paused) {
      record.status = DownloadStatus.paused;
      await _localDataSource.put(record);
    }
    return paused;
  }

  Future<bool> resume(DownloadedMediaRecord record) async {
    if (!isSupportedPlatform) return false;
    final taskId = record.taskId;
    if (taskId == null) return false;
    final task = await _downloader.taskForId(taskId);
    if (task is! DownloadTask) return false;
    final resumed = await _downloader.resume(task);
    if (resumed) {
      record.status = DownloadStatus.running;
      await _localDataSource.put(record);
    }
    return resumed;
  }

  Future<bool> cancel(DownloadedMediaRecord record) async {
    if (!isSupportedPlatform) return false;
    final taskId = record.taskId;
    final canceled =
        taskId == null || await _downloader.cancelTaskWithId(taskId);
    record
      ..status = DownloadStatus.canceled
      ..errorMessage = null;
    await _localDataSource.put(record);
    return canceled;
  }

  Future<void> delete(DownloadedMediaRecord record) async {
    if (!isSupportedPlatform) {
      await _localDataSource.delete(record);
      return;
    }
    final taskId = record.taskId;
    if (taskId != null && record.status != DownloadStatus.completed) {
      await _downloader.cancelTaskWithId(taskId);
    }
    if (record.type == DownloadedMediaType.video) {
      await _deleteProtectedVideoAssets(record);
      final downloadId = record.serverDownloadId;
      if (downloadId != null && downloadId.isNotEmpty) {
        try {
          await _offlineDownloadsRemoteDataSource.delete(downloadId);
        } on Object {
          // Server notification is best effort; local deletion must succeed.
        }
      }
    }
    await _localDataSource.delete(record);
  }

  Future<DownloadedMediaRecord> _createAndEnqueueProtectedVideo(
    DownloadedMediaRecord record,
  ) async {
    try {
      await _deviceRegistrationService.registerDevice();
    } on Object {
      // Registration is retried before future offline operations.
    }

    try {
      final deviceId = await _deviceIdentityService.getOrCreateDeviceId();
      final session = await _offlineDownloadsRemoteDataSource
          .createVideoDownload(
            videoId: record.remoteId,
            deviceId: deviceId,
            platform: _deviceIdentityService.platform,
            appVersion: _deviceIdentityService.appVersion,
          );
      await _trustedClock.recordServerTime(session.serverTime);
      if (!session.license.canPlayOffline || session.file.url.isEmpty) {
        record
          ..status = DownloadStatus.failed
          ..errorMessage = _downloadUrlUnavailableKey
          ..downloadedBytes = 0
          ..completedAt = null;
        await _localDataSource.put(record);
        return record;
      }
      return _enqueueProtectedVideo(record, session);
    } on Object catch (error) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage = _errorMessageFromObject(error)
        ..downloadedBytes = 0
        ..completedAt = null;
      await _localDataSource.put(record);
      return record;
    }
  }

  Future<DownloadedMediaRecord> _enqueueProtectedVideo(
    DownloadedMediaRecord record,
    OfflineDownloadSessionModel session,
  ) async {
    final downloadId = session.downloadId;
    if (downloadId.isEmpty) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage =
            'Offline download authorization did not include an id.';
      await _localDataSource.put(record);
      return record;
    }

    final filename = '${_safeFilename(downloadId)}.mp4';
    final task = DownloadTask(
      url: session.file.url,
      filename: filename,
      headers: buildMediaRequestHeaders(
        url: session.file.url,
        accept: session.file.mime ?? 'video/mp4',
      ),
      directory: _plainVideoDownloadDirectory,
      baseDirectory: BaseDirectory.temporary,
      group: _group,
      updates: Updates.statusAndProgress,
      retries: 2,
      allowPause: true,
      metaData: record.mediaKey,
      displayName: record.title ?? filename,
    );

    record
      ..status = DownloadStatus.queued
      ..downloadedBytes = 0
      ..completedAt = null
      ..taskId = task.taskId
      ..baseDirectory = _temporaryBaseDirectoryName
      ..directory = _plainVideoDownloadDirectory
      ..filename = filename
      ..extension = 'mp4'
      ..mimeType = session.file.mime ?? 'video/mp4'
      ..sizeBytes = max(record.sizeBytes, session.file.sizeBytes)
      ..serverDownloadId = downloadId
      ..sourceSha256 = session.file.sha256
      ..checksum = session.file.sha256
      ..urlExpiresAt = session.file.expiresAt
      ..offlineExpiresAt = session.license.offlineExpiresAt
      ..refreshAfter = session.license.refreshAfter
      ..licenseRevoked = false
      ..completionAckPending = false
      ..encryptionAlgorithm = null
      ..nonceBase64 = null
      ..hmacBase64 = null
      ..encryptedSha256 = null
      ..encryptedSizeBytes = 0
      ..errorMessage = null;
    await _localDataSource.put(record);

    final enqueued = await _downloader.enqueue(task);
    if (!enqueued) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage = 'Could not enqueue download.';
      await _localDataSource.put(record);
    }
    return record;
  }

  Future<DownloadedMediaRecord> _enqueue(
    DownloadedMediaRecord record,
    DownloadUrlModel authorization,
  ) async {
    if (!isSupportedPlatform) return record;
    final url = authorization.downloadUrl;
    if (url == null || url.isEmpty) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage = 'Download authorization did not include a URL.';
      await _localDataSource.put(record);
      return record;
    }

    final encryptedPassword = await _passwordCipher.encrypt(
      authorization.password,
      mediaKey: record.mediaKey,
    );
    final filename = _safeFilename(
      authorization.fileName ??
          record.originalName ??
          record.title ??
          record.mediaKey,
      fallbackExtension: record.extension,
    );
    final directory = record.type == DownloadedMediaType.video
        ? 'elder_brother_media/videos'
        : 'elder_brother_media/files';
    final unavailableErrorKey = await _privateStorageFileUrlFailureKey(
      record,
      authorization,
    );
    if (unavailableErrorKey != null) {
      record
        ..status = DownloadStatus.failed
        ..downloadedBytes = 0
        ..completedAt = null
        ..taskId = null
        ..baseDirectory = _baseDirectoryName
        ..directory = directory
        ..filename = filename
        ..quality = authorization.quality ?? record.quality
        ..storage = authorization.storage ?? record.storage
        ..signature = authorization.signature ?? record.signature
        ..checksum = authorization.checksum ?? record.checksum
        ..urlExpiresAt = authorization.expiresAt ?? record.urlExpiresAt
        ..mimeType = authorization.mimeType ?? record.mimeType
        ..extension = authorization.extension ?? record.extension
        ..sizeBytes = max(record.sizeBytes, authorization.sizeBytes)
        ..errorMessage = unavailableErrorKey;
      await _localDataSource.put(record);
      return record;
    }

    final task = DownloadTask(
      url: url,
      filename: filename,
      headers: buildMediaRequestHeaders(
        url: url,
        sourceHeaders: authorization.headers,
        accept: authorization.mimeType ?? record.mimeType ?? '*/*',
      ),
      directory: directory,
      baseDirectory: BaseDirectory.applicationSupport,
      group: _group,
      updates: Updates.statusAndProgress,
      retries: 2,
      allowPause: true,
      metaData: record.mediaKey,
      displayName: record.title ?? filename,
    );

    record
      ..status = DownloadStatus.queued
      ..downloadedBytes = 0
      ..completedAt = null
      ..taskId = task.taskId
      ..baseDirectory = _baseDirectoryName
      ..directory = directory
      ..filename = filename
      ..quality = authorization.quality ?? record.quality
      ..storage = authorization.storage ?? record.storage
      ..signature = authorization.signature ?? record.signature
      ..checksum = authorization.checksum ?? record.checksum
      ..urlExpiresAt = authorization.expiresAt ?? record.urlExpiresAt
      ..mimeType = authorization.mimeType ?? record.mimeType
      ..extension = authorization.extension ?? record.extension
      ..sizeBytes = max(record.sizeBytes, authorization.sizeBytes)
      ..passwordCipherText =
          encryptedPassword?.cipherText ?? record.passwordCipherText
      ..passwordNonce = encryptedPassword?.nonce ?? record.passwordNonce
      ..passwordMac = encryptedPassword?.mac ?? record.passwordMac
      ..passwordVersion = encryptedPassword?.version ?? record.passwordVersion
      ..errorMessage = null;
    await _localDataSource.put(record);

    final enqueued = await _downloader.enqueue(task);
    if (!enqueued) {
      record
        ..status = DownloadStatus.failed
        ..errorMessage = 'Could not enqueue download.';
      await _localDataSource.put(record);
    }
    return record;
  }

  bool _isPrivateStorageUrl(DownloadUrlModel authorization) {
    final url = authorization.downloadUrl;
    if (url == null || url.isEmpty) return true;
    final uri = Uri.tryParse(url);
    final path = uri?.path.toLowerCase();
    final storage = authorization.storage?.toLowerCase();
    if (path == null) return false;
    return path.startsWith('/storage/') &&
        (storage == null || storage.contains('private'));
  }

  Future<String?> _privateStorageFileUrlFailureKey(
    DownloadedMediaRecord record,
    DownloadUrlModel authorization,
  ) async {
    if (record.type != DownloadedMediaType.file ||
        !_isPrivateStorageUrl(authorization)) {
      return null;
    }

    final url = authorization.downloadUrl;
    if (url == null) return _downloadUrlUnavailableKey;
    final uri = Uri.tryParse(url);
    if (uri == null) return _downloadUrlUnavailableKey;

    final client = HttpClient()..connectionTimeout = _downloadProbeTimeout;
    try {
      final request = await client
          .openUrl('HEAD', uri)
          .timeout(_downloadProbeTimeout);
      final headers = buildMediaRequestHeaders(
        url: url,
        sourceHeaders: authorization.headers,
        accept: authorization.mimeType ?? record.mimeType ?? '*/*',
      );
      for (final entry in headers.entries) {
        request.headers.set(entry.key, entry.value);
      }

      final response = await request.close().timeout(_downloadProbeTimeout);
      final statusCode = response.statusCode;
      final mimeType = response.headers.contentType?.mimeType;
      await response.drain<void>().timeout(_downloadProbeTimeout);

      if (statusCode == HttpStatus.notFound) return _downloadUrlUnavailableKey;
      if (statusCode >= 400 && _isHtmlMimeType(mimeType)) {
        return _downloadUrlUnavailableKey;
      }
      return null;
    } on Object {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  Future<void> _handleUpdate(TaskUpdate update) async {
    final mediaKey = update.task.metaData;
    final record = mediaKey.isNotEmpty
        ? await _localDataSource.getByMediaKey(mediaKey)
        : await _localDataSource.getByTaskId(update.task.taskId);
    if (record == null) return;

    if (update is TaskProgressUpdate) {
      if (update.hasExpectedFileSize && update.expectedFileSize > 0) {
        record.sizeBytes = max(record.sizeBytes, update.expectedFileSize);
      }
      if (update.progress >= 0 && record.sizeBytes > 0) {
        record.downloadedBytes = (record.sizeBytes * update.progress)
            .round()
            .clamp(0, record.sizeBytes);
      }
      await _localDataSource.put(record);
      return;
    }

    if (update is! TaskStatusUpdate) return;
    record
      ..status = _statusFromTaskStatus(update.status)
      ..filename = update.task.filename
      ..directory = update.task.directory
      ..baseDirectory = update.task.baseDirectory == BaseDirectory.temporary
          ? _temporaryBaseDirectoryName
          : _baseDirectoryName;

    if (update.status == TaskStatus.complete) {
      if (record.type == DownloadedMediaType.video) {
        await _handleProtectedVideoComplete(record, update);
        return;
      }
      if (await _completedDownloadHasInvalidPayload(record, update)) {
        await _localDataSource.markFailedAndDeleteLocalFile(
          record,
          errorMessage: invalidDownloadedFileErrorKey,
        );
        record
          ..status = DownloadStatus.failed
          ..downloadedBytes = 0
          ..completedAt = null
          ..errorMessage = invalidDownloadedFileErrorKey;
      } else {
        final completedFileLength = await _completedFileLength(record, update);
        record
          ..sizeBytes = max(record.sizeBytes, completedFileLength)
          ..downloadedBytes = max(record.sizeBytes, completedFileLength)
          ..completedAt = DateTime.now()
          ..errorMessage = null;
      }
    } else if (update.status == TaskStatus.failed ||
        update.status == TaskStatus.notFound) {
      record.errorMessage =
          sanitizeDownloadErrorMessage(update.exception?.description) ??
          sanitizeDownloadErrorMessage(update.responseBody);
    } else if (update.status == TaskStatus.canceled) {
      record.errorMessage = null;
    }

    await _localDataSource.put(record);
  }

  Future<void> _handleProtectedVideoComplete(
    DownloadedMediaRecord record,
    TaskStatusUpdate update,
  ) async {
    final plainPath = await _resolveCompletedDownloadPath(record, update);
    if (plainPath == null) {
      record
        ..status = DownloadStatus.failed
        ..downloadedBytes = 0
        ..completedAt = null
        ..errorMessage = missingDownloadedFileErrorKey;
      await _localDataSource.put(record);
      return;
    }

    final plainFile = File(plainPath);
    try {
      if (await _completedDownloadHasInvalidPayload(record, update)) {
        await _localDataSource.markFailedAndDeleteLocalFile(
          record,
          errorMessage: invalidDownloadedFileErrorKey,
        );
        return;
      }

      final expectedSha = record.sourceSha256?.toLowerCase();
      if (expectedSha != null && expectedSha.isNotEmpty) {
        final plainSha = await _videoCryptoService.sha256OfFile(plainFile);
        if (plainSha.toLowerCase() != expectedSha) {
          await _localDataSource.markFailedAndDeleteLocalFile(
            record,
            errorMessage: invalidDownloadedFileErrorKey,
          );
          return;
        }
      }

      record
        ..status = DownloadStatus.encrypting
        ..downloadedBytes = max(record.downloadedBytes, record.sizeBytes)
        ..errorMessage = null;
      await _localDataSource.put(record);

      final downloadId = record.serverDownloadId;
      if (downloadId == null || downloadId.isEmpty) {
        throw StateError('Missing offline download id.');
      }

      final encKey = _videoCryptoService.randomBytes(32);
      final macKey = _videoCryptoService.randomBytes(32);
      final nonce = _videoCryptoService.randomBytes(16);
      final supportRoot = await Task.baseDirectoryPath(
        BaseDirectory.applicationSupport,
      );
      final relativeDirectory = _protectedVideoRelativeDirectory(downloadId);
      final encryptedFile = File(
        p.join(supportRoot, relativeDirectory, 'video.venc'),
      );

      final encryptionResult = await _videoCryptoService.encryptFile(
        input: plainFile,
        output: encryptedFile,
        encKey: encKey,
        macKey: macKey,
        nonce: nonce,
      );
      await plainFile.delete();
      await _videoSecretStore.write(
        downloadId: downloadId,
        encKey: encKey,
        macKey: macKey,
      );

      final completedAt = DateTime.now();
      await _writeProtectedVideoMetadata(
        record: record,
        encryptedFile: encryptedFile,
        nonce: nonce,
        encryptionResult: encryptionResult,
        downloadedAt: completedAt,
      );

      record
        ..status = DownloadStatus.completed
        ..baseDirectory = _baseDirectoryName
        ..directory = relativeDirectory
        ..filename = 'video.venc'
        ..extension = 'venc'
        ..mimeType = 'application/octet-stream'
        ..encryptionAlgorithm = VideoCryptoService.algorithmName
        ..nonceBase64 = base64Encode(nonce)
        ..hmacBase64 = encryptionResult.hmacBase64
        ..encryptedSha256 = encryptionResult.sha256
        ..encryptedSizeBytes = encryptionResult.sizeBytes
        ..sizeBytes = encryptionResult.sizeBytes
        ..downloadedBytes = encryptionResult.sizeBytes
        ..completedAt = completedAt
        ..completionAckPending = true
        ..errorMessage = null;
      await _localDataSource.put(record);
      await _ackCompletion(record);
    } on Object catch (error) {
      if (await plainFile.exists()) {
        try {
          await plainFile.delete();
        } on Object {
          // Best effort cleanup.
        }
      }
      final downloadId = record.serverDownloadId;
      if (downloadId != null && downloadId.isNotEmpty) {
        await _videoSecretStore.delete(downloadId);
        final supportRoot = await Task.baseDirectoryPath(
          BaseDirectory.applicationSupport,
        );
        final directory = Directory(
          p.join(supportRoot, _protectedVideoRelativeDirectory(downloadId)),
        );
        if (await directory.exists()) {
          await directory.delete(recursive: true);
        }
      }
      record
        ..status = DownloadStatus.failed
        ..downloadedBytes = 0
        ..completedAt = null
        ..completionAckPending = false
        ..errorMessage = _errorMessageFromObject(error);
      await _localDataSource.put(record);
    }
  }

  Future<void> _writeProtectedVideoMetadata({
    required DownloadedMediaRecord record,
    required File encryptedFile,
    required List<int> nonce,
    required VideoEncryptionResult encryptionResult,
    required DateTime downloadedAt,
  }) async {
    final metadata = {
      'schema_version': 1,
      'download_id': record.serverDownloadId,
      'video_id': record.remoteId.toString(),
      'title': record.title,
      'algorithm': VideoCryptoService.algorithmName,
      'nonce_base64': base64Encode(nonce),
      'hmac_base64': encryptionResult.hmacBase64,
      'source_sha256': record.sourceSha256,
      'encrypted_sha256': encryptionResult.sha256,
      'encrypted_size_bytes': encryptionResult.sizeBytes,
      'duration_seconds': record.durationSeconds,
      'offline_expires_at': record.offlineExpiresAt?.toUtc().toIso8601String(),
      'downloaded_at': downloadedAt.toUtc().toIso8601String(),
      'status': 'ready',
    };
    final metadataFile = File(
      p.join(encryptedFile.parent.path, 'metadata.json'),
    );
    await metadataFile.writeAsString(
      const JsonEncoder.withIndent('  ').convert(metadata),
    );
  }

  Future<void> _ackCompletion(DownloadedMediaRecord record) async {
    if (!record.completionAckPending) return;
    final downloadId = record.serverDownloadId;
    final encryptedSha = record.encryptedSha256;
    if (downloadId == null ||
        downloadId.isEmpty ||
        encryptedSha == null ||
        encryptedSha.isEmpty ||
        record.encryptedSizeBytes <= 0) {
      return;
    }

    try {
      await _offlineDownloadsRemoteDataSource.markComplete(
        downloadId: downloadId,
        encryptedSizeBytes: record.encryptedSizeBytes,
        encryptedSha256: encryptedSha,
        algorithm:
            record.encryptionAlgorithm ?? VideoCryptoService.algorithmName,
      );
      record.completionAckPending = false;
      await _localDataSource.put(record);
    } on Object {
      // The encrypted file is ready; acknowledge again on next startup.
    }
  }

  DownloadStatus _statusFromTaskStatus(TaskStatus status) {
    switch (status) {
      case TaskStatus.enqueued:
      case TaskStatus.waitingToRetry:
        return DownloadStatus.queued;
      case TaskStatus.running:
        return DownloadStatus.running;
      case TaskStatus.complete:
        return DownloadStatus.completed;
      case TaskStatus.paused:
        return DownloadStatus.paused;
      case TaskStatus.failed:
      case TaskStatus.notFound:
        return DownloadStatus.failed;
      case TaskStatus.canceled:
        return DownloadStatus.canceled;
    }
  }

  void _configureNotifications() {
    _downloader.configureNotificationForGroup(
      _group,
      running: const TaskNotification(
        'Downloading course media',
        '{displayName} - {progress}',
      ),
      complete: const TaskNotification(
        'Course media downloaded',
        '{displayName} is ready offline',
      ),
      error: const TaskNotification(
        'Course media download failed',
        '{displayName} could not be downloaded',
      ),
      paused: const TaskNotification(
        'Course media download paused',
        '{displayName} is paused',
      ),
      canceled: const TaskNotification(
        'Course media download canceled',
        '{displayName} was canceled',
      ),
      progressBar: true,
    );
  }

  Future<bool> _completedDownloadHasInvalidPayload(
    DownloadedMediaRecord record,
    TaskStatusUpdate update,
  ) async {
    final path = await _resolveCompletedDownloadPath(record, update);
    if (path == null) {
      _debugDownloadValidationFailure(record, 'completed file path is null');
      return false;
    }

    final invalid = await downloadedMediaFileHasInvalidPayload(
      record,
      path,
      responseBody: update.responseBody,
    );
    if (invalid) {
      _debugDownloadValidationFailure(
        record,
        'completed file contains an invalid payload',
        path: path,
        update: update,
      );
    }
    return invalid;
  }

  Future<String?> _resolveCompletedDownloadPath(
    DownloadedMediaRecord record,
    TaskStatusUpdate update,
  ) async {
    try {
      final taskPath = await update.task.filePath();
      if (taskPath.isNotEmpty && await File(taskPath).exists()) {
        return taskPath;
      }
      if (kDebugMode && taskPath.isNotEmpty) {
        debugPrint(
          'Download task path missing for ${record.mediaKey}: $taskPath',
        );
      }
    } on Object catch (error) {
      if (kDebugMode) {
        debugPrint(
          'Could not resolve downloader path for ${record.mediaKey}: $error',
        );
      }
    }

    final recordPath = await _localDataSource.resolveLocalPath(record);
    if (recordPath != null && await File(recordPath).exists()) {
      return recordPath;
    }
    if (kDebugMode && recordPath != null) {
      debugPrint(
        'Download record path missing for ${record.mediaKey}: $recordPath',
      );
    }
    return null;
  }

  Future<int> _completedFileLength(
    DownloadedMediaRecord record,
    TaskStatusUpdate update,
  ) async {
    final path = await _resolveCompletedDownloadPath(record, update);
    if (path == null) return 0;
    try {
      return await File(path).length();
    } on Object {
      return 0;
    }
  }

  void _debugDownloadValidationFailure(
    DownloadedMediaRecord record,
    String reason, {
    String? path,
    TaskStatusUpdate? update,
  }) {
    if (!kDebugMode) return;
    final responseMessage = sanitizeDownloadErrorMessage(update?.responseBody);
    debugPrint(
      'Download validation failed for ${record.mediaKey}: $reason; '
      'path=$path; mimeType=${update?.mimeType}; '
      'responseStatus=${update?.responseStatusCode}; '
      'responseMessage=$responseMessage',
    );
  }

  Future<void> _repairValidFailedDownloads() async {
    final records = await _localDataSource.getAll();
    for (final record in records) {
      if (record.status != DownloadStatus.failed ||
          record.type == DownloadedMediaType.video ||
          record.errorMessage != invalidDownloadedFileErrorKey) {
        continue;
      }

      final path = await _localDataSource.resolveLocalPath(record);
      if (path == null) continue;
      final file = File(path);
      if (!await file.exists()) continue;
      if (await downloadedMediaFileLooksInvalid(record, path)) continue;

      final length = await file.length();
      record
        ..status = DownloadStatus.completed
        ..downloadedBytes = length
        ..sizeBytes = max(record.sizeBytes, length)
        ..completedAt = DateTime.now()
        ..errorMessage = null;
      await _localDataSource.put(record);
    }
  }

  Future<void> _ackPendingCompletions() async {
    final records = await _localDataSource.getAll();
    for (final record in records) {
      if (record.type != DownloadedMediaType.video ||
          record.status != DownloadStatus.completed ||
          !record.completionAckPending) {
        continue;
      }
      await _ackCompletion(record);
    }
  }

  Future<void> _refreshDueOfflineLicenses() async {
    final records = await _localDataSource.getAll();
    for (final record in records) {
      if (record.type != DownloadedMediaType.video ||
          !record.isProtectedVideo) {
        continue;
      }
      if (record.status != DownloadStatus.completed &&
          record.status != DownloadStatus.expired) {
        continue;
      }

      if (await _trustedClock.isExpired(record.offlineExpiresAt)) {
        record.status = DownloadStatus.expired;
        await _localDataSource.put(record);
        continue;
      }
      if (!await _trustedClock.isRefreshDue(record.refreshAfter)) continue;

      final downloadId = record.serverDownloadId;
      if (downloadId == null || downloadId.isEmpty) continue;
      try {
        final refresh = await _offlineDownloadsRemoteDataSource.refresh(
          downloadId,
        );
        await _trustedClock.recordServerTime(refresh.serverTime);
        if (refresh.revoked) {
          await _deleteProtectedVideoAssets(record);
          await _localDataSource.delete(record);
          continue;
        }
        record
          ..offlineExpiresAt =
              refresh.offlineExpiresAt ?? record.offlineExpiresAt
          ..licenseRevoked = false
          ..status = DownloadStatus.completed;
        await _localDataSource.put(record);
      } on Object {
        // Refresh is retried when the app starts again or before playback.
      }
    }
  }

  Future<void> _deleteProtectedVideoAssets(DownloadedMediaRecord record) async {
    final downloadId = record.serverDownloadId;
    if (downloadId != null && downloadId.isNotEmpty) {
      await _videoSecretStore.delete(downloadId);
    }
    await _localDataSource.deleteProtectedVideoDirectory(record);
  }

  bool _isHtmlMimeType(String? mimeType) {
    final normalized = mimeType?.toLowerCase().trim();
    if (normalized == null || normalized.isEmpty) return false;
    return normalized == 'text/html' || normalized.endsWith('/html');
  }

  String _protectedVideoRelativeDirectory(String downloadId) {
    return p.join(_protectedVideoDirectory, _safePathSegment(downloadId));
  }

  String _safePathSegment(String raw) {
    final segment = raw
        .replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_')
        .replaceAll(RegExp(r'\s+'), '_')
        .trim();
    return segment.isEmpty ? 'download' : segment;
  }

  String _errorMessageFromObject(Object error) {
    final sanitized = sanitizeDownloadErrorMessage(error.toString());
    return sanitized ?? 'downloads.status_failed';
  }

  Future<DownloadedMediaRecord> _unsupportedRecord({
    required String mediaKey,
    required int remoteId,
    required int courseId,
    required String? title,
    required DownloadedMediaType type,
  }) async {
    final record =
        await _localDataSource.getByMediaKey(mediaKey) ??
        DownloadedMediaRecord();
    record
      ..mediaKey = mediaKey
      ..remoteId = remoteId
      ..courseId = courseId
      ..title = title
      ..type = type
      ..status = DownloadStatus.failed
      ..errorMessage = 'Downloads are supported on Android and iOS only.';
    await _localDataSource.put(record);
    return record;
  }

  static String _safeFilename(String raw, {String? fallbackExtension}) {
    var name = raw
        .replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (name.isEmpty) name = 'download';
    final hasExtension = RegExp(r'\.[A-Za-z0-9]{1,8}$').hasMatch(name);
    final extension = fallbackExtension?.replaceAll('.', '').trim();
    if (!hasExtension && extension != null && extension.isNotEmpty) {
      name = '$name.$extension';
    }
    return name;
  }

  static String? _extensionFromFilename(String? filename) {
    if (filename == null) return null;
    final lastDot = filename.lastIndexOf('.');
    if (lastDot < 0 || lastDot == filename.length - 1) return null;
    return filename.substring(lastDot + 1).toLowerCase();
  }

  Future<void> dispose() async {
    await _updatesSubscription?.cancel();
    _updatesSubscription = null;
    _started = false;
  }
}
