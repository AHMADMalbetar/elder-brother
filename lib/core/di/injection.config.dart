// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:common_package/common_package.dart' as _i960;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:isar_community/isar.dart' as _i214;

import '../../features/auth/data/repository/auth_repo_impl.dart' as _i751;
import '../../features/auth/data/source/auth_remote_data_source.dart' as _i777;
import '../../features/auth/domain/repository/auth_repo.dart' as _i976;
import '../../features/auth/domain/usecases/get_me_use_case.dart' as _i257;
import '../../features/auth/domain/usecases/login_use_case.dart' as _i37;
import '../../features/auth/domain/usecases/logout_use_case.dart' as _i711;
import '../../features/auth/domain/usecases/register_use_case.dart' as _i97;
import '../../features/auth/domain/usecases/verify_otp_use_case.dart' as _i509;
import '../../features/auth/view/manager/bloc/auth_bloc.dart' as _i958;
import '../../features/courses/data/repository/courses_repo_impl.dart' as _i80;
import '../../features/courses/data/source/courses_remote_data_source.dart'
    as _i712;
import '../../features/courses/domain/repository/courses_repo.dart' as _i819;
import '../../features/courses/domain/usecases/complete_video_use_case.dart'
    as _i293;
import '../../features/courses/domain/usecases/get_course_content_use_case.dart'
    as _i1013;
import '../../features/courses/domain/usecases/get_course_details_use_case.dart'
    as _i948;
import '../../features/courses/domain/usecases/get_file_download_url_use_case.dart'
    as _i636;
import '../../features/courses/domain/usecases/get_my_courses_use_case.dart'
    as _i625;
import '../../features/courses/domain/usecases/get_playback_url_use_case.dart'
    as _i1069;
import '../../features/courses/domain/usecases/get_subject_courses_use_case.dart'
    as _i730;
import '../../features/courses/domain/usecases/get_video_download_url_use_case.dart'
    as _i236;
import '../../features/courses/domain/usecases/save_video_progress_use_case.dart'
    as _i903;
import '../../features/courses/domain/usecases/search_courses_use_case.dart'
    as _i12;
import '../../features/courses/view/manager/bloc/courses_bloc.dart' as _i653;
import '../../features/downloads/data/security/offline_video_secret_store.dart'
    as _i649;
import '../../features/downloads/data/security/pdf_password_cipher.dart'
    as _i756;
import '../../features/downloads/data/security/trusted_clock_service.dart'
    as _i75;
import '../../features/downloads/data/security/video_crypto_service.dart'
    as _i277;
import '../../features/downloads/data/services/download_queue_service.dart'
    as _i937;
import '../../features/downloads/data/services/offline_video_playback_service.dart'
    as _i1004;
import '../../features/downloads/data/source/downloads_local_data_source.dart'
    as _i614;
import '../../features/downloads/data/source/offline_downloads_remote_data_source.dart'
    as _i577;
import '../../features/downloads/view/manager/bloc/downloads_bloc.dart'
    as _i801;
import '../../features/home/data/repository/home_repo_impl.dart' as _i1013;
import '../../features/home/data/source/home_remote_data_source.dart' as _i557;
import '../../features/home/domain/repository/home_repo.dart' as _i396;
import '../../features/home/domain/usecases/get_home_use_case.dart' as _i1021;
import '../../features/home/domain/usecases/get_subjects_use_case.dart'
    as _i893;
import '../../features/home/domain/usecases/notification_use_cases.dart'
    as _i605;
import '../../features/home/view/manager/bloc/home_bloc.dart' as _i648;
import '../../features/profile/data/repository/profile_repo_impl.dart' as _i265;
import '../../features/profile/data/source/profile_remote_data_source.dart'
    as _i502;
import '../../features/profile/domain/repository/profile_repo.dart' as _i275;
import '../../features/profile/domain/usecases/get_profile_me_use_case.dart'
    as _i41;
import '../../features/profile/domain/usecases/update_me_use_case.dart'
    as _i749;
import '../../features/profile/domain/usecases/update_preferences_use_case.dart'
    as _i910;
import '../../features/profile/domain/usecases/upload_avatar_use_case.dart'
    as _i421;
import '../../features/profile/view/manager/bloc/profile_bloc.dart' as _i821;
import '../../features/qr_scanner/data/repository/qr_repo_impl.dart' as _i37;
import '../../features/qr_scanner/data/source/qr_remote_data_source.dart'
    as _i624;
import '../../features/qr_scanner/domain/repository/qr_repo.dart' as _i502;
import '../../features/qr_scanner/domain/usecases/preview_qr_use_case.dart'
    as _i92;
import '../../features/qr_scanner/domain/usecases/redeem_enrollment_code_use_case.dart'
    as _i371;
import '../../features/qr_scanner/view/manager/bloc/qr_bloc.dart' as _i653;
import '../../features/study_space/data/study_space_repository.dart' as _i468;
import '../../features/study_space/view/manager/bloc/study_space_bloc.dart'
    as _i699;
import '../device/device_identity_service.dart' as _i10;
import '../device/device_registration_service.dart' as _i704;
import '../security/device_security_service.dart' as _i1068;
import '../security/screen_security_service.dart' as _i764;
import 'injection.dart' as _i464;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final injectableModule = _$InjectableModule();
  await gh.singletonAsync<_i214.Isar>(
    () => injectableModule.isar,
    preResolve: true,
  );
  gh.singleton<_i960.DioNetwork>(() => injectableModule.dio);
  gh.lazySingleton<_i10.DeviceIdentityService>(
    () => _i10.DeviceIdentityService(),
  );
  gh.lazySingleton<_i1068.DeviceSecurityService>(
    () => _i1068.DeviceSecurityService(),
  );
  gh.lazySingleton<_i764.ScreenSecurityService>(
    () => _i764.ScreenSecurityService(),
  );
  gh.lazySingleton<_i649.OfflineVideoSecretStore>(
    () => _i649.OfflineVideoSecretStore(),
  );
  gh.lazySingleton<_i756.PdfPasswordCipher>(() => _i756.PdfPasswordCipher());
  gh.lazySingleton<_i75.TrustedClockService>(() => _i75.TrustedClockService());
  gh.lazySingleton<_i277.VideoCryptoService>(() => _i277.VideoCryptoService());
  gh.lazySingleton<_i614.DownloadsLocalDataSource>(
    () => _i614.DownloadsLocalDataSource(gh<_i214.Isar>()),
  );
  gh.lazySingleton<_i468.StudySpaceRepository>(
    () => _i468.StudySpaceRepository(gh<_i214.Isar>()),
  );
  gh.factory<_i699.StudySpaceBloc>(
    () => _i699.StudySpaceBloc(gh<_i468.StudySpaceRepository>()),
  );
  gh.lazySingleton<_i777.AuthRemoteDataSource>(
    () => _i777.AuthRemoteDataSource(dioNetwork: gh<_i960.DioNetwork>()),
  );
  gh.lazySingleton<_i712.CoursesRemoteDataSource>(
    () => _i712.CoursesRemoteDataSource(dioNetwork: gh<_i960.DioNetwork>()),
  );
  gh.lazySingleton<_i577.OfflineDownloadsRemoteDataSource>(
    () => _i577.OfflineDownloadsRemoteDataSource(
      dioNetwork: gh<_i960.DioNetwork>(),
    ),
  );
  gh.lazySingleton<_i557.HomeRemoteDataSource>(
    () => _i557.HomeRemoteDataSource(dioNetwork: gh<_i960.DioNetwork>()),
  );
  gh.lazySingleton<_i502.ProfileRemoteDataSource>(
    () => _i502.ProfileRemoteDataSource(dioNetwork: gh<_i960.DioNetwork>()),
  );
  gh.lazySingleton<_i624.QrRemoteDataSource>(
    () => _i624.QrRemoteDataSource(dioNetwork: gh<_i960.DioNetwork>()),
  );
  gh.lazySingleton<_i704.DeviceRegistrationService>(
    () => _i704.DeviceRegistrationService(
      dioNetwork: gh<_i960.DioNetwork>(),
      deviceIdentityService: gh<_i10.DeviceIdentityService>(),
    ),
  );
  gh.lazySingleton<_i1004.OfflineVideoPlaybackService>(
    () => _i1004.OfflineVideoPlaybackService(
      gh<_i614.DownloadsLocalDataSource>(),
      gh<_i649.OfflineVideoSecretStore>(),
      gh<_i75.TrustedClockService>(),
      gh<_i277.VideoCryptoService>(),
      gh<_i577.OfflineDownloadsRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i819.CoursesRepo>(
    () => _i80.CoursesRepoImpl(
      coursesRemoteDataSource: gh<_i712.CoursesRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i502.QrRepo>(
    () => _i37.QrRepoImpl(qrRemoteDataSource: gh<_i624.QrRemoteDataSource>()),
  );
  gh.lazySingleton<_i396.HomeRepo>(
    () => _i1013.HomeRepoImpl(
      homeRemoteDataSource: gh<_i557.HomeRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i976.AuthRepo>(
    () => _i751.AuthRepoImpl(
      authRemoteDataSource: gh<_i777.AuthRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i275.ProfileRepo>(
    () => _i265.ProfileRepoImpl(
      profileRemoteDataSource: gh<_i502.ProfileRemoteDataSource>(),
    ),
  );
  gh.lazySingleton<_i41.GetProfileMeUseCase>(
    () => _i41.GetProfileMeUseCase(profile: gh<_i275.ProfileRepo>()),
  );
  gh.lazySingleton<_i749.UpdateMeUseCase>(
    () => _i749.UpdateMeUseCase(profile: gh<_i275.ProfileRepo>()),
  );
  gh.lazySingleton<_i910.UpdatePreferencesUseCase>(
    () => _i910.UpdatePreferencesUseCase(profile: gh<_i275.ProfileRepo>()),
  );
  gh.lazySingleton<_i421.UploadAvatarUseCase>(
    () => _i421.UploadAvatarUseCase(profile: gh<_i275.ProfileRepo>()),
  );
  gh.lazySingleton<_i293.CompleteVideoUseCase>(
    () => _i293.CompleteVideoUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i1013.GetCourseContentUseCase>(
    () => _i1013.GetCourseContentUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i948.GetCourseDetailsUseCase>(
    () => _i948.GetCourseDetailsUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i636.GetFileDownloadUrlUseCase>(
    () => _i636.GetFileDownloadUrlUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i625.GetMyCoursesUseCase>(
    () => _i625.GetMyCoursesUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i1069.GetPlaybackUrlUseCase>(
    () => _i1069.GetPlaybackUrlUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i730.GetSubjectCoursesUseCase>(
    () => _i730.GetSubjectCoursesUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i236.GetVideoDownloadUrlUseCase>(
    () => _i236.GetVideoDownloadUrlUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i903.SaveVideoProgressUseCase>(
    () => _i903.SaveVideoProgressUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i12.SearchCoursesUseCase>(
    () => _i12.SearchCoursesUseCase(courses: gh<_i819.CoursesRepo>()),
  );
  gh.lazySingleton<_i937.DownloadQueueService>(
    () => _i937.DownloadQueueService(
      gh<_i614.DownloadsLocalDataSource>(),
      gh<_i756.PdfPasswordCipher>(),
      gh<_i277.VideoCryptoService>(),
      gh<_i649.OfflineVideoSecretStore>(),
      gh<_i75.TrustedClockService>(),
      gh<_i10.DeviceIdentityService>(),
      gh<_i704.DeviceRegistrationService>(),
      gh<_i577.OfflineDownloadsRemoteDataSource>(),
      gh<_i636.GetFileDownloadUrlUseCase>(),
    ),
  );
  gh.lazySingleton<_i1021.GetHomeUseCase>(
    () => _i1021.GetHomeUseCase(home: gh<_i396.HomeRepo>()),
  );
  gh.lazySingleton<_i893.GetSubjectsUseCase>(
    () => _i893.GetSubjectsUseCase(home: gh<_i396.HomeRepo>()),
  );
  gh.lazySingleton<_i605.GetNotificationsUseCase>(
    () => _i605.GetNotificationsUseCase(home: gh<_i396.HomeRepo>()),
  );
  gh.lazySingleton<_i605.MarkNotificationReadUseCase>(
    () => _i605.MarkNotificationReadUseCase(home: gh<_i396.HomeRepo>()),
  );
  gh.lazySingleton<_i605.MarkAllNotificationsReadUseCase>(
    () => _i605.MarkAllNotificationsReadUseCase(home: gh<_i396.HomeRepo>()),
  );
  gh.factory<_i821.ProfileBloc>(
    () => _i821.ProfileBloc(
      gh<_i41.GetProfileMeUseCase>(),
      gh<_i749.UpdateMeUseCase>(),
      gh<_i421.UploadAvatarUseCase>(),
      gh<_i910.UpdatePreferencesUseCase>(),
    ),
  );
  gh.lazySingleton<_i257.GetMeUseCase>(
    () => _i257.GetMeUseCase(auth: gh<_i976.AuthRepo>()),
  );
  gh.lazySingleton<_i37.LoginUseCase>(
    () => _i37.LoginUseCase(auth: gh<_i976.AuthRepo>()),
  );
  gh.lazySingleton<_i711.LogoutUseCase>(
    () => _i711.LogoutUseCase(auth: gh<_i976.AuthRepo>()),
  );
  gh.lazySingleton<_i97.RegisterUseCase>(
    () => _i97.RegisterUseCase(auth: gh<_i976.AuthRepo>()),
  );
  gh.lazySingleton<_i509.VerifyOtpUseCase>(
    () => _i509.VerifyOtpUseCase(auth: gh<_i976.AuthRepo>()),
  );
  gh.factory<_i653.CoursesBloc>(
    () => _i653.CoursesBloc(
      gh<_i625.GetMyCoursesUseCase>(),
      gh<_i730.GetSubjectCoursesUseCase>(),
      gh<_i12.SearchCoursesUseCase>(),
      gh<_i948.GetCourseDetailsUseCase>(),
      gh<_i1013.GetCourseContentUseCase>(),
      gh<_i1069.GetPlaybackUrlUseCase>(),
      gh<_i903.SaveVideoProgressUseCase>(),
      gh<_i293.CompleteVideoUseCase>(),
      gh<_i236.GetVideoDownloadUrlUseCase>(),
      gh<_i636.GetFileDownloadUrlUseCase>(),
    ),
  );
  gh.lazySingleton<_i92.PreviewQrUseCase>(
    () => _i92.PreviewQrUseCase(qr: gh<_i502.QrRepo>()),
  );
  gh.lazySingleton<_i371.RedeemEnrollmentCodeUseCase>(
    () => _i371.RedeemEnrollmentCodeUseCase(qr: gh<_i502.QrRepo>()),
  );
  gh.factory<_i801.DownloadsBloc>(
    () => _i801.DownloadsBloc(
      gh<_i614.DownloadsLocalDataSource>(),
      gh<_i937.DownloadQueueService>(),
    ),
  );
  gh.factory<_i958.AuthBloc>(
    () => _i958.AuthBloc(
      gh<_i37.LoginUseCase>(),
      gh<_i97.RegisterUseCase>(),
      gh<_i509.VerifyOtpUseCase>(),
      gh<_i257.GetMeUseCase>(),
      gh<_i711.LogoutUseCase>(),
    ),
  );
  gh.factory<_i653.QrBloc>(
    () => _i653.QrBloc(
      gh<_i92.PreviewQrUseCase>(),
      gh<_i371.RedeemEnrollmentCodeUseCase>(),
    ),
  );
  gh.factory<_i648.HomeBloc>(
    () => _i648.HomeBloc(
      gh<_i1021.GetHomeUseCase>(),
      gh<_i893.GetSubjectsUseCase>(),
      gh<_i605.GetNotificationsUseCase>(),
      gh<_i605.MarkNotificationReadUseCase>(),
      gh<_i605.MarkAllNotificationsReadUseCase>(),
    ),
  );
  return getIt;
}

class _$InjectableModule extends _i464.InjectableModule {}
