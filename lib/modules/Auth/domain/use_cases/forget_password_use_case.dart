import 'package:awn/modules/Auth/domain/entities/forget_password_entity.dart';

import '../../../../core/network/api_results.dart';
import '../repository/auth_repository.dart';

class ForgetPasswordUseCase {
  final AuthRepository _authRepository;
  ForgetPasswordUseCase(this._authRepository);

  Future<ApiResults<bool>> call ({required ForgetPasswordEntity  data})async{
    return await _authRepository.forgetPassword(data: data);
  }
}