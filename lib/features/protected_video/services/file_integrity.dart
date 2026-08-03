import 'dart:io';

import 'package:crypto/crypto.dart';

Future<String> sha256File(File file) async {
  final digest = await sha256.bind(file.openRead()).first;
  return digest.toString().toLowerCase();
}

Future<void> verifyOriginalFile({
  required File file,
  required int expectedSize,
  required String expectedSha256,
}) async {
  if (!await file.exists()) throw StateError('DOWNLOADED_FILE_MISSING');
  final size = await file.length();
  if (size != expectedSize) throw StateError('FILE_SIZE_MISMATCH');
  final actual = await sha256File(file);
  if (actual != expectedSha256.toLowerCase()) {
    throw StateError('FILE_SHA256_MISMATCH');
  }
}
