import '../../../../../core/network/api_results.dart';
import '../entities/profile_entity.dart';
import '../repository/profile_repository.dart';

class EditProfileUseCase {
  final ProfileRepository _profileRepository;
  EditProfileUseCase(this._profileRepository);

  Future<ApiResults<ProfileEntity>> call ({required ProfileEntity data})async{
    return await _profileRepository.editProfile(data: data);
  }
}