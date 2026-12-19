
abstract class AuthHandlerInterface {
  static const String authKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String expiryKey = 'token_expiry';
  static const String refreshExpiryKey = 'refresh_token_expiry';
  static const String deviceIdKey = 'device_id';
  static const String fcmTokenKey = 'fcm_token';

  Future<bool> saveDeviceId(String deviceId);
  Future<String?> getDeviceId();

  Future<bool> saveFcmToken(String token);
  Future<String?> getFcmToken();

  Future<bool> saveToken(String token);
  Future<String?> getToken();

  Future<bool> saveRefreshToken(String token);
  Future<String?> getRefreshToken();

  Future<bool> saveTokenExpiry(String expiry);
  Future<String?> getTokenExpiry();

  Future<bool> saveRefreshTokenExpiry(String expiry);
  Future<String?> getRefreshTokenExpiry();

  Future<void> clearToken();
  Future<bool> isAuthenticated();
}
