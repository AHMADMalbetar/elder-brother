class AppConfig {
  const AppConfig._();

  static const String appName = 'Elder Brother';
  static const String orgIdentifier = 'com.elderbrother.app';
  static const String appVersion = '1.0.0';

  /// Override in CI/release builds with a host or an `/api/v1` URL.
  static const String configuredBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://elder-brothers.mustafafares.com',
  );

  /// Host root used by the existing endpoint constants, which include their
  /// own `/api/v1` prefix.
  static String get baseUrl => _withoutApiPrefix(configuredBaseUrl);

  /// Root used by the protected-video client, whose paths are relative.
  static String get protectedBaseUrl => '$baseUrl/api/v1';

  static String _withoutApiPrefix(String value) {
    final normalized = value.replaceFirst(RegExp(r'/+$'), '');
    const suffix = '/api/v1';
    return normalized.endsWith(suffix)
        ? normalized.substring(0, normalized.length - suffix.length)
        : normalized;
  }
}
