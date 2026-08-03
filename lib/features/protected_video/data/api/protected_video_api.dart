import 'package:dio/dio.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/protected_api_client.dart';
import '../dto/protected_video_dtos.dart';

class ProtectedVideoApi {
  ProtectedVideoApi(this._client);

  final ProtectedApiClient _client;

  Future<RegisteredDeviceDto> registerDevice({
    required String deviceId,
    required String platform,
    required String appVersion,
    String? deviceName,
    String? fcmToken,
    bool notificationsEnabled = true,
  }) async {
    try {
      final response = await _client.dio.post<Map<String, dynamic>>(
        '/devices/register',
        data: <String, dynamic>{
          'device_id': deviceId,
          'platform': platform,
          'app_version': appVersion,
          'device_name': deviceName,
          'fcm_token': fcmToken,
          'notifications_enabled': notificationsEnabled,
        },
      );
      return RegisteredDeviceDto.fromEnvelope(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<PlaySessionDto> createPlaySession(int videoId) async {
    try {
      final response = await _client.dio.post<Map<String, dynamic>>(
        '/videos/$videoId/play-session',
        data: const <String, dynamic>{},
      );
      return PlaySessionDto.fromEnvelope(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<OfflineDownloadDto> createOfflineDownload({
    required int videoId,
    required String deviceId,
    required String platform,
    required String appVersion,
  }) async {
    try {
      final response = await _client.dio.post<Map<String, dynamic>>(
        '/videos/$videoId/offline-downloads',
        data: <String, dynamic>{
          'device_id': deviceId,
          'platform': platform,
          'app_version': appVersion,
        },
      );
      return OfflineDownloadDto.fromEnvelope(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error, offlineCreateRequest: true);
    }
  }

  Future<OfflineCompletionDto> completeOfflineDownload({
    required String downloadId,
    required int encryptedSizeBytes,
    required String encryptedSha256,
    required String algorithm,
  }) async {
    try {
      final response = await _client.dio.post<Map<String, dynamic>>(
        '/offline-downloads/$downloadId/complete',
        data: <String, dynamic>{
          'encrypted_size_bytes': encryptedSizeBytes,
          'encrypted_sha256': encryptedSha256,
          'algorithm': algorithm,
        },
      );
      return OfflineCompletionDto.fromEnvelope(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<LicenseRefreshDto> refreshOfflineDownload(String downloadId) async {
    try {
      final response = await _client.dio.post<Map<String, dynamic>>(
        '/offline-downloads/$downloadId/refresh',
        data: const <String, dynamic>{},
      );
      return LicenseRefreshDto.fromEnvelope(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<void> deleteOfflineDownload(String downloadId) async {
    try {
      await _client.dio.delete<void>('/offline-downloads/$downloadId');
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}
