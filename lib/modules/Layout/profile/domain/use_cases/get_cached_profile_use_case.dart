import '../entities/profile_entity.dart';
import '../repository/profile_repository.dart';

class GetCachedProfileUseCase {
  final ProfileRepository _profileRepository;

  GetCachedProfileUseCase(this._profileRepository);

  ProfileEntity? call() {
    return _profileRepository.getCachedProfile();
  }
}
