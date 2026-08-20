import 'package:flutter/foundation.dart';

class AppConfig {
  AppConfig._();

  static const appName = 'HR System';
  static const requestTimeout = Duration(seconds: 25);
  static const healthCheckTimeout = Duration(seconds: 5);

  /// Override for staging/production with:
  /// flutter run --dart-define=BACKEND_URL=https://api.example.com
  static String get backendUrl {
    const configuredUrl = String.fromEnvironment('BACKEND_URL');
    if (configuredUrl.isNotEmpty) {
      return configuredUrl.replaceAll(RegExp(r'/+$'), '');
    }

    if (kIsWeb) return 'http://127.0.0.1:8000';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000';
    }
    return 'http://127.0.0.1:8000';
  }
}
