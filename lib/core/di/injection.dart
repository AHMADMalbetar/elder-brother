import 'package:common_package/common_package.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../features/protected_video/data/api/protected_video_api.dart';
import '../../features/protected_video/data/local/offline_download_local_store.dart';
import '../../features/protected_video/playback/offline_range_server.dart';
import '../../features/protected_video/services/offline_download_manager.dart';
import '../../features/protected_video/services/signed_file_downloader.dart';
import '../app_config.dart';
import '../network/protected_api_client.dart';
import '../network/server_clock.dart';
import '../security/installation_id_store.dart';
import '../security/offline_key_store.dart';
import '../security/offline_video_cipher.dart';
import '../storage/offline_video_paths.dart';
import 'injection.config.dart';

final GetIt getIt = GetIt.instance;
final GetIt sl = getIt;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
Future<void> configureDependencies() async {
  $initGetIt(getIt);

  if (!getIt.isRegistered<FlutterSecureStorage>()) {
    getIt.registerLazySingleton<FlutterSecureStorage>(FlutterSecureStorage.new);
  }
  if (!getIt.isRegistered<ServerClock>()) {
    getIt.registerLazySingleton<ServerClock>(
      () => ServerClock(getIt<FlutterSecureStorage>()),
    );
  }
  if (!getIt.isRegistered<ProtectedApiClient>()) {
    getIt.registerLazySingleton<ProtectedApiClient>(
      () => ProtectedApiClient(serverClock: getIt<ServerClock>()),
    );
  }
  if (!getIt.isRegistered<ProtectedVideoApi>()) {
    getIt.registerLazySingleton<ProtectedVideoApi>(
      () => ProtectedVideoApi(getIt<ProtectedApiClient>()),
    );
  }
  if (!getIt.isRegistered<InstallationIdStore>()) {
    getIt.registerLazySingleton<InstallationIdStore>(
      () => InstallationIdStore(getIt<FlutterSecureStorage>()),
    );
  }
  if (!getIt.isRegistered<OfflineKeyStore>()) {
    getIt.registerLazySingleton<OfflineKeyStore>(
      () => OfflineKeyStore(getIt<FlutterSecureStorage>()),
    );
  }
  if (!getIt.isRegistered<OfflineVideoCipher>()) {
    getIt.registerLazySingleton<OfflineVideoCipher>(OfflineVideoCipher.new);
  }
  if (!getIt.isRegistered<OfflineVideoPaths>()) {
    getIt.registerLazySingleton<OfflineVideoPaths>(OfflineVideoPaths.new);
  }
  if (!getIt.isRegistered<OfflineDownloadLocalStore>()) {
    getIt.registerLazySingleton<OfflineDownloadLocalStore>(
      () => OfflineDownloadLocalStore(getIt<OfflineVideoPaths>()),
    );
  }
  if (!getIt.isRegistered<SignedFileDownloader>()) {
    getIt.registerLazySingleton<SignedFileDownloader>(SignedFileDownloader.new);
  }
  if (!getIt.isRegistered<OfflineRangeServer>()) {
    getIt.registerLazySingleton<OfflineRangeServer>(
      () => OfflineRangeServer(getIt<OfflineVideoCipher>()),
    );
  }
  if (!getIt.isRegistered<OfflineDownloadManager>()) {
    getIt.registerLazySingleton<OfflineDownloadManager>(
      () => OfflineDownloadManager(
        api: getIt<ProtectedVideoApi>(),
        installationIdStore: getIt<InstallationIdStore>(),
        serverClock: getIt<ServerClock>(),
        downloader: getIt<SignedFileDownloader>(),
        paths: getIt<OfflineVideoPaths>(),
        cipher: getIt<OfflineVideoCipher>(),
        keyStore: getIt<OfflineKeyStore>(),
        localStore: getIt<OfflineDownloadLocalStore>(),
        rangeServer: getIt<OfflineRangeServer>(),
      ),
    );
  }

  await getIt<ServerClock>().load();
}

@module
abstract class InjectableModule {
  @singleton
  DioNetwork get dio => DioNetwork(
        baseUrl: AppConfig.baseUrl,
        token: SharedPreferencesHelper.getData(key: 'token')?.toString(),
        fcm: SharedPreferencesHelper.getData(key: 'fcm_token')?.toString(),
        lang: '',
        onRequestFunction: null,
      );
}
