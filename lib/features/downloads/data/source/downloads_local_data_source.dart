import 'dart:async';
import 'dart:io';

import 'package:background_downloader/background_downloader.dart';
import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';
import 'package:path/path.dart' as p;

import '../models/downloaded_media_record.dart';

const missingDownloadedFileErrorKey = 'downloads.file_missing';
const legacyDownloadedVideoErrorKey = 'downloads.video_requires_redownload';

@lazySingleton
class DownloadsLocalDataSource {
  DownloadsLocalDataSource(this._isar);

  final Isar _isar;

  IsarCollection<DownloadedMediaRecord> get _records =>
      _isar.collection<DownloadedMediaRecord>();

  Stream<List<DownloadedMediaRecord>> watchAll() {
    return _records
        .watchLazy(fireImmediately: true)
        .asyncMap((_) => getAll())
        .asBroadcastStream();
  }

  Stream<List<DownloadedMediaRecord>> watchByMediaKeys(Set<String> mediaKeys) {
    final keys = _normalizedMediaKeys(mediaKeys);
    if (keys.isEmpty) {
      return Stream<List<DownloadedMediaRecord>>.value(
        const [],
      ).asBroadcastStream();
    }

    return _records
        .watchLazy(fireImmediately: true)
        .asyncMap((_) => getByMediaKeys(keys))
        .asBroadcastStream();
  }

  Future<List<DownloadedMediaRecord>> getAll() async {
    final records = await _records.where().findAll();
    records.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return records;
  }

  Future<List<DownloadedMediaRecord>> getByMediaKeys(
    Set<String> mediaKeys,
  ) async {
    final keys = _normalizedMediaKeys(mediaKeys);
    if (keys.isEmpty) return const [];

    final records = (await _records.getAllByMediaKey(
      keys.toList(),
    )).whereType<DownloadedMediaRecord>().toList();
    for (final record in records) {
      await _repairMissingCompletedRecord(record);
    }
    records.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return records;
  }

  Future<List<DownloadedMediaRecord>> getByType(
    DownloadedMediaType type,
  ) async {
    final records = await getAll();
    return records.where((record) => record.type == type).toList();
  }

  Future<DownloadedMediaRecord?> getByMediaKey(String mediaKey) async {
    final records = await getAll();
    for (final record in records) {
      if (record.mediaKey == mediaKey) return record;
    }
    return null;
  }

  Future<DownloadedMediaRecord?> getByTaskId(String taskId) async {
    final records = await getAll();
    for (final record in records) {
      if (record.taskId == taskId) return record;
    }
    return null;
  }

  Future<DownloadedMediaRecord?> getCompletedVideo(int videoId) async {
    final record = await getByMediaKey(videoKey(videoId));
    return _completedRecordOrRepair(record);
  }

  Future<DownloadedMediaRecord?> getCompletedFile(int fileId) async {
    final record = await getByMediaKey(fileKey(fileId));
    return _completedRecordOrRepair(record);
  }

  Future<void> put(DownloadedMediaRecord record) async {
    record.updatedAt = DateTime.now();
    await _isar.writeTxn(() => _records.put(record));
  }

  Future<void> update(
    String mediaKey,
    void Function(DownloadedMediaRecord record) apply,
  ) async {
    final record = await getByMediaKey(mediaKey);
    if (record == null) return;
    apply(record);
    await put(record);
  }

  Future<void> delete(DownloadedMediaRecord record) async {
    await deleteLocalFile(record);
    await _isar.writeTxn(() => _records.delete(record.id));
  }

  Future<String?> resolveLocalPath(DownloadedMediaRecord record) async {
    final filename = record.filename;
    if (filename == null || filename.isEmpty) return null;
    final rootPath = await _resolveBaseDirectoryPath(record.baseDirectory);
    final directory = record.directory;
    return directory == null || directory.isEmpty
        ? p.join(rootPath, filename)
        : p.join(rootPath, directory, filename);
  }

  Future<bool> fileExists(DownloadedMediaRecord record) async {
    final path = await resolveLocalPath(record);
    if (path == null) return false;
    return File(path).exists();
  }

  Future<void> deleteLocalFile(DownloadedMediaRecord record) async {
    final path = await resolveLocalPath(record);
    if (path == null) return;
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<void> deleteProtectedVideoDirectory(
    DownloadedMediaRecord record,
  ) async {
    final path = await resolveLocalPath(record);
    if (path == null) return;
    final directory = File(path).parent;
    if (await directory.exists()) {
      await directory.delete(recursive: true);
    }
  }

  Future<void> markFailedAndDeleteLocalFile(
    DownloadedMediaRecord record, {
    required String errorMessage,
  }) async {
    await deleteLocalFile(record);
    record
      ..status = DownloadStatus.failed
      ..downloadedBytes = 0
      ..completedAt = null
      ..errorMessage = errorMessage;
    await put(record);
  }

  Future<void> repairMissingCompletedFiles() async {
    final records = await getAll();
    for (final record in records) {
      await _repairMissingCompletedRecord(record);
    }
  }

  Future<void> _repairMissingCompletedRecord(
    DownloadedMediaRecord record,
  ) async {
    if (record.status != DownloadStatus.completed) return;
    if (record.type == DownloadedMediaType.video && !record.isProtectedVideo) {
      await deleteLocalFile(record);
      record
        ..status = DownloadStatus.failed
        ..downloadedBytes = 0
        ..completedAt = null
        ..errorMessage = legacyDownloadedVideoErrorKey;
      await put(record);
      return;
    }
    if (await fileExists(record)) return;
    if (record.type == DownloadedMediaType.video && record.isProtectedVideo) {
      await deleteProtectedVideoDirectory(record);
    }
    record
      ..status = DownloadStatus.failed
      ..downloadedBytes = 0
      ..completedAt = null
      ..errorMessage = missingDownloadedFileErrorKey;
    await put(record);
  }

  Future<DownloadedMediaRecord?> _completedRecordOrRepair(
    DownloadedMediaRecord? record,
  ) async {
    if (record?.status != DownloadStatus.completed) return null;
    await _repairMissingCompletedRecord(record!);
    if (record.status != DownloadStatus.completed) return null;
    return await fileExists(record) ? record : null;
  }

  Set<String> _normalizedMediaKeys(Set<String> mediaKeys) {
    return mediaKeys.where((key) => key.trim().isNotEmpty).toSet();
  }

  Future<String> _resolveBaseDirectoryPath(String? baseDirectory) {
    switch (baseDirectory) {
      case 'applicationDocuments':
        return Task.baseDirectoryPath(BaseDirectory.applicationDocuments);
      case 'temporary':
        return Task.baseDirectoryPath(BaseDirectory.temporary);
      case 'applicationLibrary':
        return Task.baseDirectoryPath(BaseDirectory.applicationLibrary);
      case 'root':
        return Task.baseDirectoryPath(BaseDirectory.root);
      case 'applicationSupport':
      default:
        return Task.baseDirectoryPath(BaseDirectory.applicationSupport);
    }
  }

  static String videoKey(int videoId) => 'video:$videoId';

  static String fileKey(int fileId) => 'file:$fileId';
}
