import '../models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  });

  Future<int> getUnreadCount();

  Future<NotificationModel> markNotificationAsRead({
    required int notificationId,
  });

  Future<int> markAllNotificationsAsRead();

  Future<void> registerFcmToken({
    required String fcmToken,
    required int platform,
    required String deviceId,
  });

  Future<void> unregisterFcmToken({required String fcmToken});
}
