import 'package:awn/modules/Auth/domain/entities/signup_entity.dart';

import '../../../../core/network/api_results.dart';
import '../repository/auth_repository.dart';

class SignupUseCase {
  final AuthRepository _authRepository;
  SignupUseCase(this._authRepository);

  Future<ApiResults<bool>> call ({required SignUpEntity  data})async{
    return await _authRepository.signUp(data: data);
  }
}