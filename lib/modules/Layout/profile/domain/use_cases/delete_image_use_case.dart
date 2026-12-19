import '../../../../../core/network/api_results.dart';
import '../entities/profile_entity.dart';
import '../repository/profile_repository.dart';

class DeleteImageUseCase {
  final ProfileRepository _profileRepository;
  DeleteImageUseCase(this._profileRepository);

  Future<ApiResults<ProfileEntity>> call ()async{
    return await _profileRepository.deleteImage();
  }
}