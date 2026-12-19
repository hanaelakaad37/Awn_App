import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/profile/domain/repository/profile_repository.dart';

import '../entities/profile_entity.dart';

class GetProfileUseCase {
  final ProfileRepository _profileRepository;
  GetProfileUseCase(this._profileRepository);

  Future<ApiResults<ProfileEntity>> call ()async{
   return await _profileRepository.getProfile();
  }
}