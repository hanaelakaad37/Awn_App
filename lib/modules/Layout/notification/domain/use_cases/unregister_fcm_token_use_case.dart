import '../../../../../core/network/api_results.dart';
import '../repository/notification_repository.dart';

class UnregisterFcmTokenUseCase {
  final NotificationRepository repository;

  UnregisterFcmTokenUseCase(this.repository);

  Future<ApiResults<void>> call({required String fcmToken}) {
    return repository.unregisterFcmToken(fcmToken: fcmToken);
  }
}
