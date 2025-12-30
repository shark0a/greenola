import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:greenola/app/core/utils/helper/app_constant.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage;

  SecureStorageService(this._storage);

  /// Save token
  Future<void> saveToken(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  /// Get token
  Future<String?> getToken(String key) async {
    return await _storage.read(key: key);
  }

  /// Delete token
  Future<void> deleteToken(String key) async {
    await _storage.delete(key: key);
  }

  /// Clear all tokens
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // Shortcut methods for common tokens
  Future<void> saveAccessToken(String token) =>
      saveToken(AppConstants.keyAccessToken, token);
  Future<String?> getAccessToken() => getToken(AppConstants.keyAccessToken);

  Future<void> saveRefreshToken(String token) =>
      saveToken(AppConstants.keyRefreshToken, token);
  Future<String?> getRefreshToken() => getToken(AppConstants.keyRefreshToken);

  Future<void> saveCustomToken(String token) =>
      saveToken(AppConstants.keyCustomToken, token);
  Future<String?> getCustomToken() => getToken(AppConstants.keyCustomToken);
}
