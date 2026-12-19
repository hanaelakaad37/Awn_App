import 'package:awn/modules/Auth/domain/entities/reset_password_entity.dart';
import 'package:awn/modules/Auth/domain/repository/auth_repository.dart';

import '../../../../core/network/api_results.dart';

class ResetPasswordUseCase {
  final AuthRepository _authRepository;
  ResetPasswordUseCase(this._authRepository);

  Future<ApiResults<bool>> call ({required ResetPasswordEntity data})async{
    return await _authRepository.resetPassword(data: data);

  }
}