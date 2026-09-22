import 'dart:io';
import 'dart:math';

import '../../../core/security/offline_video_cipher.dart';

class OfflinePlaybackSession {
  OfflinePlaybackSession({
    required this.uri,
    required this.headers,
    required Future<void> Function() close,
  }) : _close = close;

  final Uri uri;
  final Map<String, String> headers;
  final Future<void> Function() _close;
  Future<void> Function()? onClosed;
  bool _closed = false;

  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _close();
    await onClosed?.call();
  }
}

class OfflineRangeServer {
  OfflineRangeServer(this._cipher);

  static const _chunkSize = 256 * 1024;
  final OfflineVideoCipher _cipher;

  Future<OfflinePlaybackSession> open({
    required File encryptedFile,
    required List<int> keyBytes,
  }) async {
    final info = await _cipher.verify(
      encryptedFile: encryptedFile,
      keyBytes: keyBytes,
    );
    final token = _randomToken();
    final headerToken = _randomToken();
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);

    server.listen((request) async {
      try {
        if (request.uri.path != '/$token' ||
            request.headers.value('X-Elder-Playback-Token') != headerToken ||
            (request.method != 'GET' && request.method != 'HEAD')) {
          request.response.statusCode = HttpStatus.notFound;
          await request.response.close();
          return;
        }
        await _serve(
          request,
          encryptedFile: encryptedFile,
          keyBytes: keyBytes,
          info: info,
        );
      } catch (_) {
        try {
          request.response.statusCode = HttpStatus.internalServerError;
          await request.response.close();
        } catch (_) {}
      }
    });

    return OfflinePlaybackSession(
      uri: Uri.parse('http://127.0.0.1:${server.port}/$token'),
      headers: <String, String>{'X-Elder-Playback-Token': headerToken},
      close: () => server.close(force: true),
    );
  }

  Future<void> _serve(
    HttpRequest request, {
    required File encryptedFile,
    required List<int> keyBytes,
    required EncryptedContainerInfo info,
  }) async {
    final total = info.cipherTextLength;
    final range = _parseRange(request.headers.value(HttpHeaders.rangeHeader), total);
    if (range == null) {
      request.response.statusCode = HttpStatus.requestedRangeNotSatisfiable;
      request.response.headers.set(HttpHeaders.contentRangeHeader, 'bytes */$total');
      await request.response.close();
      return;
    }

    final start = range.$1;
    final end = range.$2;
    final length = end - start + 1;
    request.response.headers
      ..set(HttpHeaders.contentTypeHeader, 'video/mp4')
      ..set(HttpHeaders.acceptRangesHeader, 'bytes')
      ..set(HttpHeaders.cacheControlHeader, 'private, no-store, max-age=0')
      ..set('X-Content-Type-Options', 'nosniff');

    if (request.headers.value(HttpHeaders.rangeHeader) != null) {
      request.response.statusCode = HttpStatus.partialContent;
      request.response.headers.set(
        HttpHeaders.contentRangeHeader,
        'bytes $start-$end/$total',
      );
    } else {
      request.response.statusCode = HttpStatus.ok;
    }
    request.response.contentLength = length;

    if (request.method == 'HEAD') {
      await request.response.close();
      return;
    }

    var position = start;
    while (position <= end) {
      final remaining = end - position + 1;
      final count = min(_chunkSize, remaining).toInt();
      final clear = await _cipher.decryptRange(
        encryptedFile: encryptedFile,
        info: info,
        keyBytes: keyBytes,
        plainOffset: position,
        length: count,
      );
      request.response.add(clear);
      position += count;
    }
    await request.response.close();
  }

  (int, int)? _parseRange(String? header, int total) {
    if (total <= 0) return null;
    if (header == null || header.isEmpty) return (0, total - 1);
    if (!header.startsWith('bytes=') || header.contains(',')) return null;
    final parts = header.substring(6).split('-');
    if (parts.length != 2) return null;

    if (parts.first.isEmpty) {
      final suffix = int.tryParse(parts.last);
      if (suffix == null || suffix <= 0) return null;
      final length = min(suffix, total).toInt();
      return (total - length, total - 1);
    }

    final start = int.tryParse(parts.first);
    final requestedEnd = parts.last.isEmpty ? total - 1 : int.tryParse(parts.last);
    if (start == null || requestedEnd == null || start < 0 || start >= total) {
      return null;
    }
    final end = min(requestedEnd, total - 1).toInt();
    if (end < start) return null;
    return (start, end);
  }

  String _randomToken() {
    final random = Random.secure();
    return List<String>.generate(
      32,
      (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
  }
}
