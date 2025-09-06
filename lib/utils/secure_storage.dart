import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'config.dart';

import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _accessTokenKey = 'access_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userDataKey = 'user_data';
  static const String _userRoleKey = 'user_role';

  late SharedPreferences _prefs;
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    // iOptions: IOSOptions(
    //   accessibility: KeychainItemAccessibility.first_unlock_this_device,
    // ),
  );

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Token Management
  Future<void> saveTokens(String accessToken, String refreshToken) async {
    try {
      await _secureStorage.write(key: _accessTokenKey, value: accessToken);
      await _secureStorage.write(key: _refreshTokenKey, value: refreshToken);

      AppConfig.logger.i('Tokens saved successfully');
    } catch (e) {
      AppConfig.logger.e('Failed to save tokens: $e');
      rethrow;
    }
  }

  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.read(key: _accessTokenKey);
    } catch (e) {
      AppConfig.logger.e('Failed to get access token: $e');
      return null;
    }
  }

  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: _refreshTokenKey);
    } catch (e) {
      AppConfig.logger.e('Failed to get refresh token: $e');
      return null;
    }
  }

  Future<void> clearTokens() async {
    try {
      await _secureStorage.delete(key: _accessTokenKey);
      await _secureStorage.delete(key: _refreshTokenKey);
      AppConfig.logger.i('Tokens cleared successfully');
    } catch (e) {
      AppConfig.logger.e('Failed to clear tokens: $e');
      rethrow;
    }
  }

  // User Data Management
  Future<void> saveUserData(String userData) async {
    try {
      await _prefs.setString(_userDataKey, userData);
      AppConfig.logger.i('User data saved successfully');
    } catch (e) {
      AppConfig.logger.e('Failed to save user data: $e');
      rethrow;
    }
  }

  String? getUserData() {
    try {
      return _prefs.getString(_userDataKey);
    } catch (e) {
      AppConfig.logger.e('Failed to get user data: $e');
      rethrow;
    }
  }

  Future<void> saveUserRole(String role) async {
    try {
      await _prefs.setString(_userRoleKey, role);
      AppConfig.logger.i('User role saved successfully');
    } catch (e) {
      AppConfig.logger.e('Failed to save user role: $e');
      rethrow;
    }
  }

  String? getUserRole() {
    try {
      return _prefs.getString(_userRoleKey);
    } catch (e) {
      AppConfig.logger.e('Failed to get user role: $e');
      rethrow;
    }
  }

  Future<void> clearUserData() async {
    try {
      await _prefs.remove(_userDataKey);
      await _prefs.remove(_userRoleKey);
    } catch (e) {
      AppConfig.logger.e('Failed to clear user data: $e');
      rethrow;
    }
  }


  // General Storage
  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  Future<void> clear() async {
    await _prefs.clear();
    await _secureStorage.deleteAll();
  }
}