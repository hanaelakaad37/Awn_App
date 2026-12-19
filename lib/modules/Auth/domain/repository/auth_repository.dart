import 'package:awn/modules/Auth/domain/entities/forget_password_entity.dart';
import 'package:awn/modules/Auth/domain/entities/login_entity.dart';
import 'package:awn/modules/Auth/domain/entities/reset_password_entity.dart';

import '../../../../core/network/api_results.dart';
import '../entities/signup_entity.dart';

abstract class AuthRepository {
  Future<ApiResults<bool>> login({required LoginEntity data});
  Future<ApiResults<bool>> signUp({required SignUpEntity data});
  Future<ApiResults<bool>> forgetPassword({required ForgetPasswordEntity data});
  Future<ApiResults<bool>> resetPassword({required ResetPasswordEntity data});

}