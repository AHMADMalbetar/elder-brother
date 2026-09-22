import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../models/downloaded_media_record.dart';

class EncryptedPdfPassword {
  const EncryptedPdfPassword({
    required this.cipherText,
    required this.nonce,
    required this.mac,
    required this.version,
  });

  final String cipherText;
  final String nonce;
  final String mac;
  final int version;
}

@lazySingleton
class PdfPasswordCipher {
  PdfPasswordCipher()
    : _secureStorage = const FlutterSecureStorage(),
      _algorithm = AesGcm.with256bits();

  PdfPasswordCipher.forTesting({
    FlutterSecureStorage? secureStorage,
    AesGcm? algorithm,
  }) : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
       _algorithm = algorithm ?? AesGcm.with256bits();

  static const _keyName = 'elder_pdf_password_aes_key_v1';
  static const _version = 1;

  final FlutterSecureStorage _secureStorage;
  final AesGcm _algorithm;

  Future<EncryptedPdfPassword?> encrypt(
    String? password, {
    required String mediaKey,
  }) async {
    if (password == null || password.isEmpty) return null;
    final secretKey = await _getOrCreateKey();
    final secretBox = await _algorithm.encrypt(
      utf8.encode(password),
      secretKey: secretKey,
      aad: utf8.encode(mediaKey),
    );
    return EncryptedPdfPassword(
      cipherText: base64Encode(secretBox.cipherText),
      nonce: base64Encode(secretBox.nonce),
      mac: base64Encode(secretBox.mac.bytes),
      version: _version,
    );
  }

  Future<String?> decrypt(DownloadedMediaRecord record) async {
    final cipherText = record.passwordCipherText;
    final nonce = record.passwordNonce;
    final mac = record.passwordMac;
    if (cipherText == null || nonce == null || mac == null) return null;

    final secretKey = await _readKey();
    if (secretKey == null) return null;

    final box = SecretBox(
      base64Decode(cipherText),
      nonce: base64Decode(nonce),
      mac: Mac(base64Decode(mac)),
    );
    final clearBytes = await _algorithm.decrypt(
      box,
      secretKey: secretKey,
      aad: utf8.encode(record.mediaKey),
    );
    return utf8.decode(clearBytes);
  }

  Future<void> clearKeyForTestsOnly() => _secureStorage.delete(key: _keyName);

  Future<SecretKey> _getOrCreateKey() async {
    final existing = await _readKey();
    if (existing != null) return existing;

    final secretKey = await _algorithm.newSecretKey();
    final bytes = await secretKey.extractBytes();
    await _secureStorage.write(key: _keyName, value: base64Encode(bytes));
    return secretKey;
  }

  Future<SecretKey?> _readKey() async {
    final value = await _secureStorage.read(key: _keyName);
    if (value == null || value.isEmpty) return null;
    return SecretKey(base64Decode(value));
  }
}
