import '../../../../../core/network/api_results.dart';
import '../repository/notification_repository.dart';

class MarkAllNotificationsAsReadUseCase {
  final NotificationRepository repository;

  MarkAllNotificationsAsReadUseCase(this.repository);

  Future<ApiResults<int>> call() {
    return repository.markAllNotificationsAsRead();
  }
}
