import 'package:dio/dio.dart';

import 'api_constants.dart';
import 'api_interface.dart';
import 'api_log_interceptors.dart';
import 'auth_interceptor.dart';
import '../auth_handler/auth_handler_interface.dart';
import '../auth_handler/auth_session_manager.dart';

class DioApiClient implements ApiInterface {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseURL,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 20),
    ),
  );

  DioApiClient(
    AuthHandlerInterface storage,
    AuthSessionManager sessionManager,
  ) {
    _interceptors(storage, sessionManager);
  }

  void _interceptors(
    AuthHandlerInterface storage,
    AuthSessionManager sessionManager,
  ) {
    dio.interceptors.addAll([
      AuthInterceptor(storage, sessionManager, dio),
      ApiLogsInterceptor(),
    ]);
  }

  @override
  Future<dynamic> delete(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.delete(endpoint, queryParameters: queryParameters);
  }

  @override
  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await dio.get(endpoint, queryParameters: queryParameters);
  }

  @override
  Future<dynamic> patch(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? body,
  }) async {
    return await dio.patch(
      endpoint,
      queryParameters: queryParameters,
      data: body,
    );
  }

  @override
  Future<dynamic> post(
    String endpoint, {
    queryParameters,
    dynamic body,
  }) async {
    return await dio.post(
      endpoint,
      queryParameters: queryParameters,
      data: body,
    );
  }

  @override
  Future<dynamic> put(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? body,
  }) async {
    return await dio.put(
      endpoint,
      queryParameters: queryParameters,
      data: body,
    );
  }
}
