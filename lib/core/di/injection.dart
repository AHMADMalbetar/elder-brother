import 'package:common_package/common_package.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../app_config.dart';
import '../device/device_registration_service.dart';
import '../network/app_header_interceptor.dart';
import '../network/auth_token_interceptor.dart';
import '../network/guarded_dio_network.dart';
import '../network/network_log_interceptor.dart';
import '../../features/downloads/data/models/downloaded_media_record.dart';
import '../../features/downloads/data/services/offline_video_playback_service.dart';
import '../../features/downloads/data/services/download_queue_service.dart';
import '../../features/study_space/data/models/study_category_record.dart';
import '../../features/study_space/data/models/study_file_record.dart';
import 'injection.config.dart';

final GetIt getIt = GetIt.instance;

/// Alias kept for existing call sites that use [sl].
final GetIt sl = getIt;

@InjectableInit(
  initializerName: r'$initGetIt',
  preferRelativeImports: true,
  asExtension: false,
)
Future<void> configureDependencies() async {
  await $initGetIt(getIt);
  await getIt<OfflineVideoPlaybackService>().clearTempPlaybackFiles();
  try {
    await getIt<DeviceRegistrationService>().registerDevice();
  } on Object {
    // Device registration is retried before protected offline downloads.
  }
  await getIt<DownloadQueueService>().start();
}

@module
abstract class InjectableModule {
  static const _isarName = 'elder_brother_downloads';

  @preResolve
  @singleton
  Future<Isar> get isar async {
    final existing = Isar.getInstance(_isarName);
    if (existing != null) return existing;
    final dir = await getApplicationSupportDirectory();
    return Isar.open(
      [
        DownloadedMediaRecordSchema,
        StudyCategoryRecordSchema,
        StudyFileRecordSchema,
      ],
      directory: dir.path,
      name: _isarName,
    );
  }

  @singleton
  DioNetwork get dio {
    final network = GuardedDioNetwork(
      baseUrl: AppConfig.baseUrl,
      // Dynamic auth/FCM headers are applied by application interceptors.
      token: null,
      fcm: null,
      lang: null,
      onRequestFunction: null,
      interceptors: [
        AppHeaderInterceptor(),
        AuthTokenInterceptor(),
        NetworkLogInterceptor(),
      ],
    );
    // DioNetwork installs its legacy verbose logger internally. It can expose
    // credentials, signed URLs, and protected response bodies, so the app uses
    // the redacting debug-only logger above instead.
    DioNetwork.dio.interceptors.removeWhere(
      (interceptor) => interceptor is LoggerInterceptor,
    );
    return network;
  }
}
