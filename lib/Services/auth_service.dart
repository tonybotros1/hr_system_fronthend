import 'dart:async';
import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../Config/app_config.dart';
import '../Models/auth/login_response_model.dart';

class AuthService extends GetxService {
  final http.Client _client = http.Client();

  Future<bool> checkConnection() async {
    try {
      final response = await _client
          .get(Uri.parse('${AppConfig.backendUrl}/health'))
          .timeout(AppConfig.healthCheckTimeout);
      if (response.statusCode != 200) return false;
      return _decodeBody(response.body)['status'] == 'ok';
    } catch (_) {
      return false;
    }
  }

  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client
          .post(
            Uri.parse('${AppConfig.backendUrl}/auth/login'),
            headers: const {
              'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: {'email': email.trim().toLowerCase(), 'password': password},
          )
          .timeout(AppConfig.requestTimeout);

      final body = _decodeBody(response.body);
      if (response.statusCode != 200) {
        throw AuthException(
          body['detail']?.toString() ?? 'Unable to login. Please try again.',
          statusCode: response.statusCode,
        );
      }

      final login = LoginResponseModel.fromJson(body);
      if (login.userId.isEmpty ||
          login.companyId.isEmpty ||
          login.accessToken.isEmpty ||
          login.refreshToken.isEmpty) {
        throw const AuthException(
          'The server returned an invalid login response.',
        );
      }
      return login;
    } on TimeoutException {
      throw const AuthException(
        'The server is taking too long to respond. Please try again.',
      );
    } on http.ClientException {
      throw const AuthException(
        'Cannot connect to the server. Check your connection and backend URL.',
      );
    }
  }

  Future<void> logout(String refreshToken) async {
    if (refreshToken.isEmpty) return;
    try {
      await _client
          .post(
            Uri.parse('${AppConfig.backendUrl}/auth/logout'),
            headers: const {
              'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: {'refresh_token': refreshToken},
          )
          .timeout(AppConfig.requestTimeout);
    } catch (_) {
      // Local logout must still succeed when the backend is unavailable.
    }
  }

  Map<String, dynamic> _decodeBody(String rawBody) {
    try {
      final decoded = jsonDecode(rawBody);
      if (decoded is Map<String, dynamic>) return decoded;
    } catch (_) {}
    return const {};
  }

  @override
  void onClose() {
    _client.close();
    super.onClose();
  }
}

class AuthException implements Exception {
  const AuthException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;
}
