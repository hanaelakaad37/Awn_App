import '../../../../../core/network/api_interface.dart';
import '../../../../../core/network/endpoints.dart';
import '../models/notification_model.dart';
import 'notification_remote_data_source.dart';

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final ApiInterface _apiInterface;

  NotificationRemoteDataSourceImpl(this._apiInterface);

  @override
  Future<List<NotificationModel>> getNotifications({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  }) async {
    final response = await _apiInterface.get(
      Endpoints.notifications,
      queryParameters: {
        'unreadOnly': unreadOnly,
        'page': page,
        'pageSize': pageSize,
      },
    );

    final List<dynamic> data = response.data;
    return data.map((item) => NotificationModel.fromJson(item)).toList();
  }

  @override
  Future<int> getUnreadCount() async {
    final response = await _apiInterface.get(Endpoints.unreadCount);

    return response.data['unreadCount'] as int;
  }

  @override
  Future<NotificationModel> markNotificationAsRead({
    required int notificationId,
  }) async {
    final response = await _apiInterface.patch(
      '${Endpoints.notifications}/$notificationId/read',
      body: {},
    );

    return NotificationModel.fromJson(response.data);
  }

  @override
  Future<int> markAllNotificationsAsRead() async {
    final response = await _apiInterface.patch(
      Endpoints.markAllNotificationsAsRead,
      body: {},
    );

    return response.data['updated'] as int;
  }

  @override
  Future<void> registerFcmToken({
    required String fcmToken,
    required int platform,
    required String deviceId,
  }) async {
    await _apiInterface.post(
      Endpoints.registerToken,
      body: {'fcmToken': fcmToken, 'platform': platform, 'deviceId': deviceId},
    );
  }

  @override
  Future<void> unregisterFcmToken({required String fcmToken}) async {
    await _apiInterface.post(
      Endpoints.unregisterToken,
      body: {'fcmToken': fcmToken},
    );
  }
}
