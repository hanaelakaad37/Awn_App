import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Auth/domain/entities/login_entity.dart';
import 'package:awn/modules/Auth/domain/repository/auth_repository.dart';

class LoginUseCase {
final AuthRepository _authRepository;
LoginUseCase(this._authRepository);

Future<ApiResults<bool>> call ({required LoginEntity  data})async{
  return await _authRepository.login(data: data);
}
}