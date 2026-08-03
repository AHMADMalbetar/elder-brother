import 'package:common_package/common_package.dart';
import 'package:cryptography_flutter/cryptography_flutter.dart'
    show FlutterCryptography;
import 'package:flutter/material.dart';

import 'app.dart';
import 'core/di/injection.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FlutterCryptography.enable();
  final navigatorKey = GlobalKey<NavigatorState>();

  await bootstrapApp(
    AppBootstrapConfig(
      navigatorKey: navigatorKey,
      app: App(navigatorKey: navigatorKey),
      configureDependencies: configureDependencies,
      enableNotifications: false,
      fallbackLocale: const Locale('ar'),
      startLocale: const Locale('ar'),
      supportedLocales: const <Locale>[
        Locale('en'),
        Locale('ar'),
      ],
      translationsAssetPath: 'assets/translations',
      fcmTokenKey: 'fcm_token',
    ),
  );
}
