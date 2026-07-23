import 'package:common_package/common_package.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../app_config.dart';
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
  $initGetIt(getIt);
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
