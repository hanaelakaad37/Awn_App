import '../../../../../core/network/api_results.dart';
import '../entities/notification_entity.dart';
import '../repository/notification_repository.dart';

class GetNotificationsUseCase {
  final NotificationRepository repository;

  GetNotificationsUseCase(this.repository);

  Future<ApiResults<List<NotificationEntity>>> call({
    required bool unreadOnly,
    required int page,
    required int pageSize,
  }) {
    return repository.getNotifications(
      unreadOnly: unreadOnly,
      page: page,
      pageSize: pageSize,
    );
  }
}
