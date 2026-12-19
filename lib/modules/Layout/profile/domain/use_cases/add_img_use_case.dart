import '../../../../../core/network/api_results.dart';
import '../entities/profile_entity.dart';
import '../repository/profile_repository.dart';

class AddImgUsecase {
  final ProfileRepository _profileRepository;
  AddImgUsecase(this._profileRepository);

  Future<ApiResults<ProfileEntity>> call ({required String imgPath})async{
    return await _profileRepository.addImage(imgPath: imgPath);
  }
}