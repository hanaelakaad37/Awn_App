import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'auth_handler_interface.dart';

class AuthHandlerImp implements AuthHandlerInterface {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  @override
  Future<bool> saveToken(String token) async {
    await _storage.write(key: AuthHandlerInterface.authKey, value: token);

    return true;
  }

  @override
  Future<String?> getToken() async {
    return await _storage.read(key: AuthHandlerInterface.authKey);
  }

  @override
  Future<bool> saveRefreshToken(String token) async {
    await _storage.write(
      key: AuthHandlerInterface.refreshTokenKey,
      value: token,
    );

    return true;
  }

  @override
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: AuthHandlerInterface.refreshTokenKey);
  }

  @override
  Future<bool> saveTokenExpiry(String expiry) async {
    await _storage.write(key: AuthHandlerInterface.expiryKey, value: expiry);

    return true;
  }

  @override
  Future<String?> getTokenExpiry() async {
    return await _storage.read(key: AuthHandlerInterface.expiryKey);
  }
  @override
  Future<bool> saveRefreshTokenExpiry(String expiry) async {
    await _storage.write(
      key: AuthHandlerInterface.refreshExpiryKey,
      value: expiry,
    );
    return true;
  }

  @override
  Future<String?> getRefreshTokenExpiry() async {
    return await _storage.read(
      key: AuthHandlerInterface.refreshExpiryKey,
    );
  }
  @override
  Future<bool> isAuthenticated() async {
    final token = await getToken();

    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> clearToken() async {
    await _storage.delete(key: AuthHandlerInterface.authKey);

    await _storage.delete(key: AuthHandlerInterface.refreshTokenKey);
    await _storage.delete(key: AuthHandlerInterface.refreshExpiryKey,);
    await _storage.delete(key: AuthHandlerInterface.expiryKey);
  }


  @override
  Future<bool> saveDeviceId(String deviceId) async {
    await _storage.write(
      key: AuthHandlerInterface.deviceIdKey,
      value: deviceId,
    );
    return true;
  }

  @override
  Future<String?> getDeviceId() async {
    return await _storage.read(
      key: AuthHandlerInterface.deviceIdKey,
    );
  }

  @override
  Future<bool> saveFcmToken(String token) async {
    await _storage.write(
      key: AuthHandlerInterface.fcmTokenKey,
      value: token,
    );
    return true;
  }

  @override
  Future<String?> getFcmToken() async {
    return await _storage.read(
      key: AuthHandlerInterface.fcmTokenKey,
    );
  }
}
