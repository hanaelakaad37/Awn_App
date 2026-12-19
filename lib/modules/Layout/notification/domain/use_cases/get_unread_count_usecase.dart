import '../../../../../core/network/api_results.dart';
import '../repository/notification_repository.dart';

class GetUnreadCountUseCase {
  final NotificationRepository repository;

  GetUnreadCountUseCase(this.repository);

  Future<ApiResults<int>> call() {
    return repository.getUnreadCount();
  }
}
