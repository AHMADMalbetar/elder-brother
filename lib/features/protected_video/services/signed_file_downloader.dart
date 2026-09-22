import 'dart:io';

import 'package:dio/dio.dart';

class SignedFileDownloader {
  SignedFileDownloader()
      : _dio = Dio(
          BaseOptions(
            connectTimeout: const Duration(seconds: 20),
            receiveTimeout: const Duration(minutes: 15),
          ),
        );

  final Dio _dio;

  Future<void> download({
    required Uri signedUrl,
    required File destination,
    required int expectedBytes,
    required void Function(int received, int total) onProgress,
    CancelToken? cancelToken,
  }) async {
    if (await destination.exists()) await destination.delete();
    await destination.parent.create(recursive: true);

    await _dio.download(
      signedUrl.toString(),
      destination.path,
      cancelToken: cancelToken,
      deleteOnError: true,
      options: Options(
        responseType: ResponseType.bytes,
        followRedirects: true,
        headers: const <String, dynamic>{
          'Accept': 'video/mp4,application/octet-stream',
        },
      ),
      onReceiveProgress: onProgress,
    );

    final actual = await destination.length();
    if (actual != expectedBytes) {
      await destination.delete();
      throw StateError('FILE_SIZE_MISMATCH');
    }
  }
}
