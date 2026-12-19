import '../../../../../core/network/api_results.dart';
import '../repository/notification_repository.dart';

class RegisterFcmTokenUseCase {
  final NotificationRepository repository;

  RegisterFcmTokenUseCase(this.repository);

  Future<ApiResults<void>> call({
    required String fcmToken,
    required int platform,
    required String deviceId,
  }) {
    return repository.registerFcmToken(
      fcmToken: fcmToken,
      platform: platform,
      deviceId: deviceId,
    );
  }
}
