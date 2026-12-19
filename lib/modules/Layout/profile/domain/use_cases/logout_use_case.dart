import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/profile/domain/repository/profile_repository.dart';

class LogoutUseCase {
  final ProfileRepository _profileRepository;
  LogoutUseCase(this._profileRepository);

  Future<ApiResults<bool>> call({required String refreshToken}) async {
    return await _profileRepository.logout(refreshToken: refreshToken);
  }
}
