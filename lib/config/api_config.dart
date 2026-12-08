import 'package:flutter/foundation.dart';

// Uses the API running beside the Chrome app or on the development machine.
// Set CARELOOP_API_BASE_URL with --dart-define to override for a target device.
abstract final class ApiConfig {
  static const _configuredBaseUrl = String.fromEnvironment(
    'CARELOOP_API_BASE_URL',
  );

  static String get baseUrl => _configuredBaseUrl.isNotEmpty
      ? _configuredBaseUrl
      : kIsWeb
      ? 'http://127.0.0.1:8000'
      : 'http://10.0.2.2:8000';
}
