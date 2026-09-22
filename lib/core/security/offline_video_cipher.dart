import 'dart:io';

import 'package:cryptography/cryptography.dart';

class EncryptedFileResult {
  const EncryptedFileResult({
    required this.keyBytes,
    required this.algorithm,
  });

  final List<int> keyBytes;
  final String algorithm;
}

class EncryptedContainerInfo {
  const EncryptedContainerInfo({
    required this.nonce,
    required this.headerLength,
    required this.cipherTextLength,
    required this.mac,
  });

  final List<int> nonce;
  final int headerLength;
  final int cipherTextLength;
  final Mac mac;
}

class OfflineVideoCipher {
  static const algorithmLabel = 'AES-256-CTR+HMAC-SHA256';
  static const _magic = <int>[0x45, 0x56, 0x30, 0x31]; // EV01
  static const _macLength = 32;

  final AesCtr _authenticatedCipher = AesCtr.with256bits(
    macAlgorithm: Hmac.sha256(),
  );
  final AesCtr _rangeCipher = AesCtr.with256bits(
    macAlgorithm: MacAlgorithm.empty,
  );

  Future<EncryptedFileResult> encrypt({
    required File plainFile,
    required File encryptedFile,
  }) async {
    final secretKey = await _authenticatedCipher.newSecretKey();
    final keyBytes = await secretKey.extractBytes();
    final nonce = _authenticatedCipher.newNonce();

    await encryptedFile.parent.create(recursive: true);
    if (await encryptedFile.exists()) await encryptedFile.delete();

    final sink = encryptedFile.openWrite();
    Mac? finalMac;
    var completed = false;

    try {
      sink.add(_magic);
      sink.add(<int>[nonce.length]);
      sink.add(nonce);
      final encryptedStream = _authenticatedCipher.encryptStream(
        plainFile.openRead(),
        secretKey: secretKey,
        nonce: nonce,
        onMac: (mac) => finalMac = mac,
      );
      await sink.addStream(encryptedStream);
      if (finalMac == null) {
        throw StateError('ENCRYPTION_MAC_NOT_CREATED');
      }
      sink.add(finalMac!.bytes);
      await sink.flush();
      completed = true;
    } finally {
      await sink.close();
      if (!completed && await encryptedFile.exists()) {
        await encryptedFile.delete();
      }
    }

    return EncryptedFileResult(
      keyBytes: keyBytes,
      algorithm: algorithmLabel,
    );
  }

  Future<EncryptedContainerInfo> inspect(File encryptedFile) async {
    final length = await encryptedFile.length();
    final random = await encryptedFile.open();
    try {
      final magic = await _readExact(random, 4);
      if (!_sameBytes(magic, _magic)) {
        throw StateError('UNSUPPORTED_ENCRYPTED_FILE');
      }
      final nonceLengthBytes = await _readExact(random, 1);
      final nonceLength = nonceLengthBytes.first;
      if (nonceLength <= 0 || nonceLength > 32) {
        throw StateError('INVALID_ENCRYPTED_FILE');
      }
      final nonce = await _readExact(random, nonceLength);
      final headerLength = 5 + nonceLength;
      final cipherTextLength = length - headerLength - _macLength;
      if (cipherTextLength <= 0) {
        throw StateError('INVALID_ENCRYPTED_FILE');
      }
      await random.setPosition(headerLength + cipherTextLength);
      final mac = Mac(await _readExact(random, _macLength));
      return EncryptedContainerInfo(
        nonce: nonce,
        headerLength: headerLength,
        cipherTextLength: cipherTextLength,
        mac: mac,
      );
    } finally {
      await random.close();
    }
  }

  Future<EncryptedContainerInfo> verify({
    required File encryptedFile,
    required List<int> keyBytes,
  }) async {
    final info = await inspect(encryptedFile);
    final secretKey = SecretKey(keyBytes);
    await _authenticatedCipher
        .decryptStream(
          encryptedFile.openRead(
            info.headerLength,
            info.headerLength + info.cipherTextLength,
          ),
          secretKey: secretKey,
          nonce: info.nonce,
          mac: info.mac,
        )
        .drain<void>();
    return info;
  }

  Future<List<int>> decryptRange({
    required File encryptedFile,
    required EncryptedContainerInfo info,
    required List<int> keyBytes,
    required int plainOffset,
    required int length,
  }) async {
    if (plainOffset < 0 ||
        length < 0 ||
        plainOffset + length > info.cipherTextLength) {
      throw RangeError('Requested range is outside encrypted media');
    }
    final random = await encryptedFile.open();
    try {
      await random.setPosition(info.headerLength + plainOffset);
      final cipherText = await _readExact(random, length);
      return _rangeCipher.decrypt(
        SecretBox(
          cipherText,
          nonce: info.nonce,
          mac: Mac.empty,
        ),
        secretKey: SecretKey(keyBytes),
        keyStreamIndex: plainOffset,
      );
    } finally {
      await random.close();
    }
  }

  Future<List<int>> _readExact(RandomAccessFile file, int count) async {
    final result = <int>[];
    while (result.length < count) {
      final chunk = await file.read(count - result.length);
      if (chunk.isEmpty) throw StateError('TRUNCATED_ENCRYPTED_FILE');
      result.addAll(chunk);
    }
    return result;
  }

  bool _sameBytes(List<int> left, List<int> right) {
    if (left.length != right.length) return false;
    var difference = 0;
    for (var index = 0; index < left.length; index++) {
      difference |= left[index] ^ right[index];
    }
    return difference == 0;
  }
}
