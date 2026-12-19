import '../../../../../core/network/api_results.dart';
import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<ApiResults<List<NotificationEntity>>> getNotifications({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  });

  Future<ApiResults<int>> getUnreadCount();

  Future<ApiResults<NotificationEntity>> markNotificationAsRead({
    required int notificationId,
  });

  Future<ApiResults<int>> markAllNotificationsAsRead();

  Future<ApiResults<void>> registerFcmToken({
    required String fcmToken,
    required int platform,
    required String deviceId,
  });

  Future<ApiResults<void>> unregisterFcmToken({required String fcmToken});
}
