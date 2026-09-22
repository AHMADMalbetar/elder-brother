import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../../../../core/storage/offline_video_paths.dart';
import '../../domain/offline_video_record.dart';

class OfflineDownloadLocalStore {
  OfflineDownloadLocalStore(this._paths);

  final OfflineVideoPaths _paths;
  Future<void> _tail = Future<void>.value();

  Future<T> _synchronized<T>(Future<T> Function() action) {
    final completer = Completer<T>();
    _tail = _tail.then((_) async {
      try {
        completer.complete(await action());
      } catch (error, stackTrace) {
        completer.completeError(error, stackTrace);
      }
    });
    return completer.future;
  }

  Future<List<OfflineVideoRecord>> all() {
    return _synchronized(() async {
      final records = await _readUnsafe();
      records.sort((a, b) {
        final left = a.completedAt ?? a.serverTimeAtLastSync;
        final right = b.completedAt ?? b.serverTimeAtLastSync;
        return right.compareTo(left);
      });
      return List<OfflineVideoRecord>.unmodifiable(records);
    });
  }

  Future<OfflineVideoRecord?> find(String downloadId) {
    return _synchronized(() async {
      final records = await _readUnsafe();
      for (final record in records) {
        if (record.downloadId == downloadId) return record;
      }
      return null;
    });
  }

  Future<OfflineVideoRecord?> findCompletedByVideoId(int videoId) {
    return _synchronized(() async {
      final records = await _readUnsafe();
      for (final record in records.reversed) {
        if (record.videoId == videoId &&
            record.status == OfflineDownloadStatus.completed &&
            record.revokeReason == null) {
          return record;
        }
      }
      return null;
    });
  }

  Future<void> upsert(OfflineVideoRecord record) {
    return _synchronized(() async {
      final records = await _readUnsafe();
      final index = records.indexWhere((item) => item.downloadId == record.downloadId);
      if (index < 0) {
        records.add(record);
      } else {
        records[index] = record;
      }
      await _writeUnsafe(records);
    });
  }

  Future<void> update(
    String downloadId,
    OfflineVideoRecord Function(OfflineVideoRecord current) transform,
  ) {
    return _synchronized(() async {
      final records = await _readUnsafe();
      final index = records.indexWhere((item) => item.downloadId == downloadId);
      if (index < 0) throw StateError('OFFLINE_DOWNLOAD_NOT_FOUND_LOCALLY');
      records[index] = transform(records[index]);
      await _writeUnsafe(records);
    });
  }

  Future<void> remove(String downloadId) {
    return _synchronized(() async {
      final records = await _readUnsafe();
      records.removeWhere((item) => item.downloadId == downloadId);
      await _writeUnsafe(records);
    });
  }

  Future<List<OfflineVideoRecord>> _readUnsafe() async {
    final file = await _paths.metadataFile();
    if (!await file.exists()) return <OfflineVideoRecord>[];
    final raw = await file.readAsString();
    if (raw.trim().isEmpty) return <OfflineVideoRecord>[];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) throw const FormatException('Invalid metadata root');
      return decoded
          .whereType<Map>()
          .map(
            (item) => OfflineVideoRecord.fromJson(
              item.map((key, value) => MapEntry(key.toString(), value)),
            ),
          )
          .toList(growable: true);
    } catch (_) {
      final backup = File('${file.path}.corrupt.${DateTime.now().millisecondsSinceEpoch}');
      await file.rename(backup.path);
      return <OfflineVideoRecord>[];
    }
  }

  Future<void> _writeUnsafe(List<OfflineVideoRecord> records) async {
    final file = await _paths.metadataFile();
    await file.parent.create(recursive: true);
    final temporary = File('${file.path}.tmp');
    final payload = jsonEncode(records.map((record) => record.toJson()).toList());
    await temporary.writeAsString(payload, flush: true);
    if (await file.exists()) await file.delete();
    await temporary.rename(file.path);
  }
}
