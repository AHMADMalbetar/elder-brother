import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:elder_brother/features/downloads/data/models/downloaded_media_record.dart';
import 'package:elder_brother/features/downloads/data/security/video_crypto_service.dart';
import 'package:elder_brother/features/downloads/data/source/downloads_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:path/path.dart' as p;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Isar.initializeIsarCore(
      libraries: {Abi.current(): await _isarCoreLibraryPath()},
    );
  });

  test(
    'getByMediaKeys returns matching records and repairs missing files',
    () async {
      final tempDir = await Directory.systemTemp.createTemp(
        'elder-downloads-local-test',
      );
      final isar = await Isar.open(
        [DownloadedMediaRecordSchema],
        directory: tempDir.path,
        name: 'downloads_${DateTime.now().microsecondsSinceEpoch}',
        inspector: false,
      );
      addTearDown(() async {
        if (isar.isOpen) {
          await isar.close(deleteFromDisk: true);
        }
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      });

      final protectedVideoFile = File(p.join(tempDir.path, 'video.venc'));
      await protectedVideoFile.writeAsBytes(<int>[7, 8, 9, 10]);
      final legacyVideoFile = File(p.join(tempDir.path, 'lesson.mp4'));
      await legacyVideoFile.writeAsBytes(<int>[0, 0, 0, 24]);
      final directLegacyVideoFile = File(
        p.join(tempDir.path, 'direct-lesson.mp4'),
      );
      await directLegacyVideoFile.writeAsBytes(<int>[0, 0, 0, 24]);

      final dataSource = DownloadsLocalDataSource(isar);
      final videoRecord = _protectedVideoRecord(
        mediaKey: DownloadsLocalDataSource.videoKey(1),
        remoteId: 1,
        directory: tempDir.path,
        filename: p.basename(protectedVideoFile.path),
      );
      final legacyVideoRecord = _completedRecord(
        mediaKey: DownloadsLocalDataSource.videoKey(8),
        remoteId: 8,
        type: DownloadedMediaType.video,
        directory: tempDir.path,
        filename: p.basename(legacyVideoFile.path),
      );
      final missingFileRecord = _completedRecord(
        mediaKey: DownloadsLocalDataSource.fileKey(2),
        remoteId: 2,
        type: DownloadedMediaType.file,
        directory: tempDir.path,
        filename: 'missing.pdf',
      );
      final directLegacyRecord = _completedRecord(
        mediaKey: DownloadsLocalDataSource.videoKey(7),
        remoteId: 7,
        type: DownloadedMediaType.video,
        directory: tempDir.path,
        filename: p.basename(directLegacyVideoFile.path),
      );
      final unrelatedRecord = _completedRecord(
        mediaKey: DownloadsLocalDataSource.videoKey(9),
        remoteId: 9,
        type: DownloadedMediaType.video,
        directory: tempDir.path,
        filename: p.basename(protectedVideoFile.path),
      );

      await dataSource.put(videoRecord);
      await dataSource.put(legacyVideoRecord);
      await dataSource.put(missingFileRecord);
      await dataSource.put(directLegacyRecord);
      await dataSource.put(unrelatedRecord);

      final records = await dataSource.getByMediaKeys({
        DownloadsLocalDataSource.videoKey(1),
        DownloadsLocalDataSource.videoKey(8),
        DownloadsLocalDataSource.fileKey(2),
      });
      final recordsByKey = {
        for (final record in records) record.mediaKey: record,
      };

      expect(
        recordsByKey.keys,
        unorderedEquals([
          DownloadsLocalDataSource.videoKey(1),
          DownloadsLocalDataSource.videoKey(8),
          DownloadsLocalDataSource.fileKey(2),
        ]),
      );
      expect(
        recordsByKey[DownloadsLocalDataSource.videoKey(1)]?.status,
        DownloadStatus.completed,
      );

      final legacy = recordsByKey[DownloadsLocalDataSource.videoKey(8)];
      expect(legacy?.status, DownloadStatus.failed);
      expect(legacy?.completedAt, isNull);
      expect(legacy?.downloadedBytes, 0);
      expect(legacy?.errorMessage, legacyDownloadedVideoErrorKey);
      expect(await legacyVideoFile.exists(), isFalse);

      final repaired = recordsByKey[DownloadsLocalDataSource.fileKey(2)];
      expect(repaired?.status, DownloadStatus.failed);
      expect(repaired?.completedAt, isNull);
      expect(repaired?.downloadedBytes, 0);
      expect(repaired?.errorMessage, missingDownloadedFileErrorKey);

      final persistedMissing = await dataSource.getByMediaKey(
        DownloadsLocalDataSource.fileKey(2),
      );
      expect(persistedMissing?.status, DownloadStatus.failed);

      expect(await dataSource.getCompletedVideo(7), isNull);
      final repairedDirectLegacy = await dataSource.getByMediaKey(
        DownloadsLocalDataSource.videoKey(7),
      );
      expect(repairedDirectLegacy?.status, DownloadStatus.failed);
      expect(repairedDirectLegacy?.errorMessage, legacyDownloadedVideoErrorKey);
      expect(await directLegacyVideoFile.exists(), isFalse);
    },
  );
}

Future<String> _isarCoreLibraryPath() async {
  final packageConfigFile = File('.dart_tool/package_config.json').absolute;
  final packageConfig = jsonDecode(await packageConfigFile.readAsString());
  final packages = packageConfig['packages'] as List<dynamic>;
  final flutterLibsPackage = packages.cast<Map<String, dynamic>>().firstWhere(
    (package) => package['name'] == 'isar_community_flutter_libs',
  );
  final rootUri = Uri.parse(flutterLibsPackage['rootUri'] as String);
  final resolvedRootUri = rootUri.isAbsolute
      ? rootUri
      : packageConfigFile.parent.uri.resolveUri(rootUri);
  final rootPath = resolvedRootUri.toFilePath(windows: Platform.isWindows);

  if (Platform.isWindows) {
    return p.join(rootPath, 'windows', 'libisar.dll');
  }
  if (Platform.isLinux) {
    return p.join(rootPath, 'linux', 'libisar.so');
  }
  if (Platform.isMacOS) {
    return p.join(rootPath, 'macos', 'libisar.dylib');
  }
  throw UnsupportedError(
    'Unsupported Isar test platform: ${Platform.operatingSystem}',
  );
}

DownloadedMediaRecord _protectedVideoRecord({
  required String mediaKey,
  required int remoteId,
  required String directory,
  required String filename,
}) {
  return _completedRecord(
      mediaKey: mediaKey,
      remoteId: remoteId,
      type: DownloadedMediaType.video,
      directory: directory,
      filename: filename,
    )
    ..serverDownloadId = 'download-$remoteId'
    ..encryptionAlgorithm = VideoCryptoService.algorithmName
    ..nonceBase64 = 'bm9uY2U='
    ..hmacBase64 = 'aG1hYw=='
    ..encryptedSha256 = 'abc'
    ..encryptedSizeBytes = 4;
}

DownloadedMediaRecord _completedRecord({
  required String mediaKey,
  required int remoteId,
  required DownloadedMediaType type,
  required String directory,
  required String filename,
}) {
  return DownloadedMediaRecord()
    ..mediaKey = mediaKey
    ..remoteId = remoteId
    ..courseId = 3
    ..type = type
    ..status = DownloadStatus.completed
    ..baseDirectory = 'root'
    ..directory = directory
    ..filename = filename
    ..downloadedBytes = 10
    ..sizeBytes = 10
    ..completedAt = DateTime(2026, 8, 1);
}
