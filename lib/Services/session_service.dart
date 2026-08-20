import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Models/auth/login_response_model.dart';

class SessionService extends GetxService {
  static const _userIdKey = 'userId';
  static const _companyIdKey = 'companyId';
  static const _companyNameKey = 'companyName';
  static const _userEmailKey = 'userEmail';
  static const _accessTokenKey = 'accessToken';
  static const _sessionIdKey = 'sessionId';
  static const _rolesKey = 'roles';
  static const _permissionsKey = 'permissions';
  static const _refreshTokenKey = 'refreshToken';

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  late SharedPreferences _preferences;

  Future<SessionService> initialize() async {
    _preferences = await SharedPreferences.getInstance();
    return this;
  }

  String get userId => _preferences.getString(_userIdKey) ?? '';
  String get companyId => _preferences.getString(_companyIdKey) ?? '';
  String get companyName => _preferences.getString(_companyNameKey) ?? '';
  String get userEmail => _preferences.getString(_userEmailKey) ?? '';
  String get accessToken => _preferences.getString(_accessTokenKey) ?? '';
  String get sessionId => _preferences.getString(_sessionIdKey) ?? '';

  List<String> get roles => _readStringList(_rolesKey);
  List<String> get permissions => _readStringList(_permissionsKey);

  bool get isLoggedIn =>
      userId.isNotEmpty && companyId.isNotEmpty && accessToken.isNotEmpty;

  bool hasPermission(String permission) {
    return roles.contains('company_holder') ||
        roles.contains('admin') ||
        permissions.contains(permission);
  }

  Future<String> getRefreshToken() async {
    return await _secureStorage.read(key: _refreshTokenKey) ?? '';
  }

  Future<void> saveLogin(LoginResponseModel login) async {
    await Future.wait([
      _preferences.setString(_userIdKey, login.userId),
      _preferences.setString(_companyIdKey, login.companyId),
      _preferences.setString(_companyNameKey, login.companyName),
      _preferences.setString(_userEmailKey, login.email),
      _preferences.setString(_accessTokenKey, login.accessToken),
      _preferences.setString(_sessionIdKey, login.sessionId),
      _preferences.setString(_rolesKey, jsonEncode(login.roles)),
      _preferences.setString(_permissionsKey, jsonEncode(login.permissions)),
      _secureStorage.write(key: _refreshTokenKey, value: login.refreshToken),
    ]);
  }

  Future<void> clear() async {
    await Future.wait([
      _preferences.remove(_userIdKey),
      _preferences.remove(_companyIdKey),
      _preferences.remove(_companyNameKey),
      _preferences.remove(_userEmailKey),
      _preferences.remove(_accessTokenKey),
      _preferences.remove(_sessionIdKey),
      _preferences.remove(_rolesKey),
      _preferences.remove(_permissionsKey),
      _secureStorage.delete(key: _refreshTokenKey),
    ]);
  }

  List<String> _readStringList(String key) {
    try {
      final value = jsonDecode(_preferences.getString(key) ?? '[]');
      if (value is! List) return const [];
      return value.map((item) => item.toString()).toList(growable: false);
    } catch (_) {
      return const [];
    }
  }
}
