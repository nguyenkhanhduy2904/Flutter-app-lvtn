import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  return const FlutterSecureStorage();
});

final tokenStorageProvider = Provider<TokenStorage>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return TokenStorage(storage);
});

class TokenStorage {
  TokenStorage(this._storage);
  final FlutterSecureStorage _storage;

  static const String _accessTokenKey = "access_token";
  static const String _refreshTokenKey = "refresh_token";

  String? _cachedAccessToken;

  Future<void> saveAccessToken(String token) async {
    _cachedAccessToken = token;
    await _storage.write(key: _accessTokenKey, value: token);
  }

  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: _refreshTokenKey, value: token);
  }

  Future<String?> readAccessToken() async {
    if (_cachedAccessToken != null) {
      return _cachedAccessToken;
    }

    _cachedAccessToken = await _storage.read(key: _accessTokenKey);

    return _cachedAccessToken;
  }

  Future<String?> readRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  Future<void> deleteAccessToken() async {
    await _storage.delete(key: _accessTokenKey);
  }

  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: _refreshTokenKey);
  }

  Future<void> clearTokens() async {
    _cachedAccessToken = null;
    await Future.wait([deleteAccessToken(), deleteRefreshToken()]);
  }

  bool isAccessTokenValid(String? token) {
    if (token == null || token.isEmpty) {
      return false;
    }
    try {
      return !JwtDecoder.isExpired(token);
    } catch (error) {
      return false;
    }
  }
}
