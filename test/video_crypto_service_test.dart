import 'dart:convert';
import 'dart:io';

import 'package:elder_brother/features/downloads/data/security/video_crypto_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('encrypts videos to protected bytes and decrypts them back', () async {
    final tempDir = await Directory.systemTemp.createTemp(
      'elder-video-crypto-test',
    );
    addTearDown(() async {
      if (await tempDir.exists()) await tempDir.delete(recursive: true);
    });

    final plainBytes = <int>[
      0,
      0,
      0,
      24,
      ...ascii.encode('ftyp'),
      ...List<int>.generate(4096, (index) => index % 251),
    ];
    final input = File(p.join(tempDir.path, 'lesson.mp4'));
    final encrypted = File(p.join(tempDir.path, 'video.venc'));
    final decrypted = File(p.join(tempDir.path, 'decrypted.mp4'));
    await input.writeAsBytes(plainBytes);

    final service = VideoCryptoService();
    final encKey = service.randomBytes(32);
    final macKey = service.randomBytes(32);
    final nonce = service.randomBytes(16);

    final result = await service.encryptFile(
      input: input,
      output: encrypted,
      encKey: encKey,
      macKey: macKey,
      nonce: nonce,
    );

    final encryptedPrefix = await encrypted
        .openRead(0, 128)
        .expand((e) => e)
        .toList();
    expect(
      utf8.decode(encryptedPrefix, allowMalformed: true),
      isNot(contains('ftyp')),
    );
    expect(
      await service.verifyHmac(
        file: encrypted,
        macKey: macKey,
        expectedHmacBase64: result.hmacBase64,
      ),
      isTrue,
    );

    final tampered = await encrypted.readAsBytes();
    tampered[0] = tampered[0] ^ 0xFF;
    await encrypted.writeAsBytes(tampered);
    expect(
      await service.verifyHmac(
        file: encrypted,
        macKey: macKey,
        expectedHmacBase64: result.hmacBase64,
      ),
      isFalse,
    );

    tampered[0] = tampered[0] ^ 0xFF;
    await encrypted.writeAsBytes(tampered);
    await service.decryptToFile(
      input: encrypted,
      output: decrypted,
      encKey: encKey,
      nonce: nonce,
    );
    expect(await decrypted.readAsBytes(), plainBytes);
  });
}
