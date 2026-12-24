import 'dart:async';
import 'package:dio/dio.dart';
import '../auth_handler/auth_handler_interface.dart';
import '../auth_handler/auth_session_manager.dart';

class AuthInterceptor extends Interceptor {
  final AuthHandlerInterface _storage;
  final AuthSessionManager _sessionManager;
  final Dio _dio;

  Future<bool>? _refreshFuture;

  AuthInterceptor(this._storage, this._sessionManager, this._dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _storage.getToken();

      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }

      handler.next(options);
    } catch (error) {
      handler.reject(DioException(requestOptions: options, error: error));
    }
  }

  Future<bool> _refreshToken() async {
    if (_refreshFuture != null) {
      return await _refreshFuture!;
    }

    _refreshFuture = _sessionManager.refreshSession();

    try {
      return await _refreshFuture!;
    } finally {
      _refreshFuture = null;
    }
  }

  @override
  void onError(DioException error, ErrorInterceptorHandler handler) async {
    final requestOptions = error.requestOptions;

    if (error.response?.statusCode != 401) {
      return handler.next(error);
    }

    if (requestOptions.extra['retried'] == true) {
      return handler.next(error);
    }

    try {
      final refreshed = await _refreshToken();

      if (!refreshed) {
        return handler.next(error);
      }

      final newToken = await _storage.getToken();

      if (newToken == null || newToken.isEmpty) {
        return handler.next(error);
      }

      requestOptions.headers['Authorization'] = 'Bearer $newToken';

      requestOptions.extra['retried'] = true;

      final response = await _dio.fetch(requestOptions);

      return handler.resolve(response);
    } on DioException catch (refreshError) {
      return handler.next(refreshError);
    } catch (refreshError) {
      return handler.next(
        DioException(requestOptions: requestOptions, error: refreshError),
      );
    }
  }
}
