import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_endpoints.dart';
import '../models/offline_video_models.dart';

@lazySingleton
class OfflineDownloadsRemoteDataSource with HandlingApiManager {
  OfflineDownloadsRemoteDataSource({required this.dioNetwork});

  final DioNetwork dioNetwork;

  Future<OfflineDownloadSessionModel> createVideoDownload({
    required int videoId,
    required String deviceId,
    required String platform,
    required String appVersion,
  }) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.videoOfflineDownloads(videoId),
        data: {
          'device_id': deviceId,
          'platform': platform,
          'app_version': appVersion,
        },
      ),
      jsonConvert: OfflineDownloadSessionModel.fromJson,
    );
  }

  Future<void> markComplete({
    required String downloadId,
    required int encryptedSizeBytes,
    required String encryptedSha256,
    required String algorithm,
  }) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.offlineDownloadComplete(downloadId),
        data: {
          'encrypted_size_bytes': encryptedSizeBytes,
          'encrypted_sha256': encryptedSha256,
          'algorithm': algorithm,
        },
      ),
      jsonConvert: (_) {},
    );
  }

  Future<OfflineLicenseRefreshModel> refresh(String downloadId) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.postData(
        endPoint: ApiEndpoints.offlineDownloadRefresh(downloadId),
        data: const {},
      ),
      jsonConvert: OfflineLicenseRefreshModel.fromJson,
    );
  }

  Future<void> delete(String downloadId) {
    return wrapHandlingApi(
      tryCall: () => dioNetwork.deleteData(
        endPoint: ApiEndpoints.offlineDownload(downloadId),
      ),
      jsonConvert: (_) {},
    );
  }
}
