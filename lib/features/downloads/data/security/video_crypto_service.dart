import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class VideoEncryptionResult {
  const VideoEncryptionResult({
    required this.hmacBase64,
    required this.sha256,
    required this.sizeBytes,
  });

  final String hmacBase64;
  final String sha256;
  final int sizeBytes;
}

@lazySingleton
class VideoCryptoService {
  VideoCryptoService()
    : _cipher = AesCtr.with256bits(macAlgorithm: MacAlgorithm.empty),
      _random = Random.secure();

  static const algorithmName = 'AES-256-CTR+HMAC-SHA256';

  final Cipher _cipher;
  final Random _random;

  List<int> randomBytes(int length) {
    return List<int>.generate(length, (_) => _random.nextInt(256));
  }

  Future<VideoEncryptionResult> encryptFile({
    required File input,
    required File output,
    required List<int> encKey,
    required List<int> macKey,
    required List<int> nonce,
  }) async {
    await output.parent.create(recursive: true);
    if (await output.exists()) await output.delete();

    final hmacSink = _DigestSink();
    final hmacInput = crypto.Hmac(
      crypto.sha256,
      macKey,
    ).startChunkedConversion(hmacSink);
    final shaSink = _DigestSink();
    final shaInput = crypto.sha256.startChunkedConversion(shaSink);
    final outputSink = output.openWrite();
    var sizeBytes = 0;

    try {
      final encryptedStream = _cipher.encryptStream(
        input.openRead(),
        secretKey: SecretKey(encKey),
        nonce: nonce,
        onMac: (_) {},
        allowUseSameBytes: true,
      );

      await for (final chunk in encryptedStream) {
        sizeBytes += chunk.length;
        hmacInput.add(chunk);
        shaInput.add(chunk);
        outputSink.add(chunk);
      }
      await outputSink.flush();
      await outputSink.close();
      hmacInput.close();
      shaInput.close();

      return VideoEncryptionResult(
        hmacBase64: base64Encode(hmacSink.value.bytes),
        sha256: _hex(hmac: shaSink.value.bytes),
        sizeBytes: sizeBytes,
      );
    } on Object {
      unawaited(outputSink.close());
      if (await output.exists()) await output.delete();
      rethrow;
    }
  }

  Future<File> decryptToTempFile({
    required File input,
    required List<int> encKey,
    required List<int> nonce,
    required String downloadId,
  }) async {
    final tempDir = await getTemporaryDirectory();
    final playbackDir = Directory(p.join(tempDir.path, 'playback'));
    await playbackDir.create(recursive: true);
    final fileName =
        '${_safePathSegment(downloadId)}_${DateTime.now().microsecondsSinceEpoch}.mp4';
    final output = File(p.join(playbackDir.path, fileName));
    await decryptToFile(
      input: input,
      output: output,
      encKey: encKey,
      nonce: nonce,
    );
    return output;
  }

  Future<void> decryptToFile({
    required File input,
    required File output,
    required List<int> encKey,
    required List<int> nonce,
  }) async {
    await output.parent.create(recursive: true);
    if (await output.exists()) await output.delete();
    final outputSink = output.openWrite();
    try {
      final decryptedStream = _cipher.decryptStream(
        input.openRead(),
        secretKey: SecretKey(encKey),
        nonce: nonce,
        mac: Mac.empty,
        allowUseSameBytes: true,
      );
      await for (final chunk in decryptedStream) {
        outputSink.add(chunk);
      }
      await outputSink.flush();
      await outputSink.close();
    } on Object {
      unawaited(outputSink.close());
      if (await output.exists()) await output.delete();
      rethrow;
    }
  }

  Future<bool> verifyHmac({
    required File file,
    required List<int> macKey,
    required String expectedHmacBase64,
  }) async {
    final expected = base64Decode(expectedHmacBase64);
    final actual = await hmacSha256(file: file, key: macKey);
    return _constantTimeEquals(actual, expected);
  }

  Future<List<int>> hmacSha256({
    required File file,
    required List<int> key,
  }) async {
    final digestSink = _DigestSink();
    final inputSink = crypto.Hmac(
      crypto.sha256,
      key,
    ).startChunkedConversion(digestSink);
    await for (final chunk in file.openRead()) {
      inputSink.add(chunk);
    }
    inputSink.close();
    return digestSink.value.bytes;
  }

  Future<String> sha256OfFile(File file) async {
    final digestSink = _DigestSink();
    final inputSink = crypto.sha256.startChunkedConversion(digestSink);
    await for (final chunk in file.openRead()) {
      inputSink.add(chunk);
    }
    inputSink.close();
    return _hex(hmac: digestSink.value.bytes);
  }

  bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }

  String _safePathSegment(String value) {
    final safe = value.replaceAll(RegExp(r'[\\/:*?"<>|]+'), '_').trim();
    return safe.isEmpty ? 'download' : safe;
  }

  String _hex({required List<int> hmac}) {
    final buffer = StringBuffer();
    for (final byte in hmac) {
      buffer.write(byte.toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}

class _DigestSink implements Sink<crypto.Digest> {
  late crypto.Digest value;

  @override
  void add(crypto.Digest data) {
    value = data;
  }

  @override
  void close() {}
}
