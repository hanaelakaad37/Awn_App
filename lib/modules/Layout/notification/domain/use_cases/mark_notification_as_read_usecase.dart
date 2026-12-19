import '../../../../../core/network/api_results.dart';
import '../entities/notification_entity.dart';
import '../repository/notification_repository.dart';

class MarkNotificationAsReadUseCase {
  final NotificationRepository repository;

  MarkNotificationAsReadUseCase(this.repository);

  Future<ApiResults<NotificationEntity>> call({required int notificationId}) {
    return repository.markNotificationAsRead(notificationId: notificationId);
  }
}
