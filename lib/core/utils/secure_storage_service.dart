import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

import '../../features/login/infrastructure/entities/response/login_response.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _loginResponseKey = 'login_response';

  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
  }

  Future<String?> getAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: _refreshTokenKey, value: token);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  Future<void> saveLoginResponse(LoginResponse loginResponse) async {
    await _storage.write(key: _loginResponseKey, value: jsonEncode(loginResponse.toJson()));
  }

  Future<LoginResponse?> getLoginResponse() async {
    final String? loginResponseJson = await _storage.read(key: _loginResponseKey);
    if (loginResponseJson != null) {
      return LoginResponse.fromJson(jsonDecode(loginResponseJson));
    }
    return null;
  }

  Future<void> deleteAllTokens() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _loginResponseKey);
  }
}
