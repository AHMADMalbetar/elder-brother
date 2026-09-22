import 'dart:io';

import 'package:elder_brother/core/security/offline_video_cipher.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory directory;
  late File plain;
  late File encrypted;
  late OfflineVideoCipher cipher;

  setUp(() async {
    directory = await Directory.systemTemp.createTemp('elder-cipher-test-');
    plain = File('${directory.path}/plain.mp4');
    encrypted = File('${directory.path}/encrypted.ev1');
    cipher = OfflineVideoCipher();
    await plain.writeAsBytes(
      List<int>.generate(1024 * 1024 + 37, (index) => index % 251),
      flush: true,
    );
  });

  tearDown(() async {
    if (await directory.exists()) await directory.delete(recursive: true);
  });

  test('encrypts, authenticates, and decrypts arbitrary ranges', () async {
    final result = await cipher.encrypt(
      plainFile: plain,
      encryptedFile: encrypted,
    );
    final info = await cipher.verify(
      encryptedFile: encrypted,
      keyBytes: result.keyBytes,
    );
    final clear = await cipher.decryptRange(
      encryptedFile: encrypted,
      info: info,
      keyBytes: result.keyBytes,
      plainOffset: 12345,
      length: 50000,
    );
    final original = await plain.openRead(12345, 12345 + 50000).fold<List<int>>(
          <int>[],
          (bytes, chunk) => bytes..addAll(chunk),
        );
    expect(clear, original);
  });

  test('rejects a modified ciphertext', () async {
    final result = await cipher.encrypt(
      plainFile: plain,
      encryptedFile: encrypted,
    );
    final random = await encrypted.open(mode: FileMode.append);
    await random.close();
    final bytes = await encrypted.readAsBytes();
    bytes[40] ^= 1;
    await encrypted.writeAsBytes(bytes, flush: true);

    expect(
      () => cipher.verify(
        encryptedFile: encrypted,
        keyBytes: result.keyBytes,
      ),
      throwsA(anything),
    );
  });

  test('rejects a wrong key', () async {
    await cipher.encrypt(plainFile: plain, encryptedFile: encrypted);
    expect(
      () => cipher.verify(
        encryptedFile: encrypted,
        keyBytes: List<int>.filled(32, 7),
      ),
      throwsA(anything),
    );
  });

  test('rejects a truncated container', () async {
    final result = await cipher.encrypt(
      plainFile: plain,
      encryptedFile: encrypted,
    );
    final bytes = await encrypted.readAsBytes();
    await encrypted.writeAsBytes(bytes.sublist(0, 10), flush: true);
    expect(
      () => cipher.verify(
        encryptedFile: encrypted,
        keyBytes: result.keyBytes,
      ),
      throwsA(anything),
    );
  });
}
