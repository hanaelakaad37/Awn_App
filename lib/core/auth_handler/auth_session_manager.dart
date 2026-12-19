import 'package:dio/dio.dart';
import 'auth_handler_interface.dart';
import '../network/api_constants.dart';
import '../network/endpoints.dart';
import '../../modules/Auth/data/models/auth_response_model.dart';
import '../../modules/Auth/data/models/refresh_token_request_model.dart';

class AuthSessionManager {
  final AuthHandlerInterface _storage;

  late final Dio _refreshDio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseURL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  AuthSessionManager(this._storage);


  /// يجدد التوكن
  Future<bool> refreshSession() async {
    final refreshToken = await _storage.getRefreshToken();

    if (refreshToken == null || refreshToken.isEmpty) {
      await _storage.clearToken();
      return false;
    }

    try {
      final response = await _refreshDio.post(
        Endpoints.refreshToken,
        data: RefreshTokenRequestModel(refreshToken: refreshToken).toJson(),
      );

      final authResponse = AuthResponseModel.fromJson(response.data);

      await _storage.saveToken(authResponse.token);
      await _storage.saveRefreshToken(authResponse.refreshToken);
      await _storage.saveTokenExpiry(authResponse.expiresAt.toIso8601String());
      await _storage.saveRefreshTokenExpiry(
        authResponse.refreshTokenExpiresAt.toIso8601String(),
      );

      return true;
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;

      if (statusCode == 400 || statusCode == 401) {
        await _storage.clearToken();
        return false;
      }

      rethrow;
    }
  }

  Future<bool> validateSession() async {
    final token = await _storage.getToken();
    final tokenExpiry = await _storage.getTokenExpiry();
    final refreshToken = await _storage.getRefreshToken();
    final refreshExpiry = await _storage.getRefreshTokenExpiry();

    if (token == null ||
        token.isEmpty ||
        tokenExpiry == null ||
        refreshToken == null ||
        refreshToken.isEmpty ||
        refreshExpiry == null) {
      await _storage.clearToken();
      return false;
    }

    final accessExpiryDate = DateTime.tryParse(tokenExpiry);
    final refreshExpiryDate = DateTime.tryParse(refreshExpiry);

    if (accessExpiryDate == null || refreshExpiryDate == null) {
      await _storage.clearToken();
      return false;
    }

    final now = DateTime.now().toUtc();

    if (!now.isBefore(refreshExpiryDate.toUtc())) {
      await _storage.clearToken();
      return false;
    }

    if (now.isBefore(accessExpiryDate.toUtc())) {
      return true;
    }

    return await refreshSession();
  }
}
