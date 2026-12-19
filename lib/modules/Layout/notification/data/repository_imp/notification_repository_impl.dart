import 'package:awn/core/failures/api_error_handler.dart';
import 'package:dio/dio.dart';

import '../../../../../core/failures/server_faliuer.dart';
import '../../../../../core/network/api_results.dart';
import '../../domain/entities/notification_entity.dart';
import '../../domain/repository/notification_repository.dart';
import '../data_source/notification_remote_data_source.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource _remoteDataSource;

  NotificationRepositoryImpl(this._remoteDataSource);

  @override
  Future<ApiResults<List<NotificationEntity>>> getNotifications({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await _remoteDataSource.getNotifications(
        unreadOnly: unreadOnly,
        page: page,
        pageSize: pageSize,
      );

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<int>> getUnreadCount() async {
    try {
      final response = await _remoteDataSource.getUnreadCount();

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<NotificationEntity>> markNotificationAsRead({
    required int notificationId,
  }) async {
    try {
      final response = await _remoteDataSource.markNotificationAsRead(
        notificationId: notificationId,
      );

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<int>> markAllNotificationsAsRead() async {
    try {
      final response = await _remoteDataSource.markAllNotificationsAsRead();

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<void>> registerFcmToken({
    required String fcmToken,
    required int platform,
    required String deviceId,
  }) async {
    try {
      await _remoteDataSource.registerFcmToken(
        fcmToken: fcmToken,
        platform: platform,
        deviceId: deviceId,
      );

      return ApiResults.success(data: null);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<void>> unregisterFcmToken({
    required String fcmToken,
  }) async {
    try {
      await _remoteDataSource.unregisterFcmToken(fcmToken: fcmToken);

      return ApiResults.success(data: null);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }
}
