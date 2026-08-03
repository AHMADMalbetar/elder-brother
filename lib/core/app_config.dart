class AppConfig {
  const AppConfig._();

  static const String appName = 'Elder Brother';
  static const String orgIdentifier = 'com.elderbrother.app';
  static const String appVersion = '1.0.0';

  /// Override in CI/release builds with:
  /// --dart-define=API_BASE_URL=https://host.example/api/v1
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://elder-brothers.mustafafares.com/api/v1',
  );
}
