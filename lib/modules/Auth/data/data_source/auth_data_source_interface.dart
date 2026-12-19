import 'package:awn/modules/Auth/data/models/login_request_model.dart';
import 'package:awn/modules/Auth/data/models/signup_request_model.dart';

import '../models/auth_response_model.dart';
import '../models/forgot_password_request_model.dart';
import '../models/refresh_token_request_model.dart';
import '../models/reset_password_request_model.dart';

abstract class AuthDataSourceInterface {
  Future<AuthResponseModel> login({required LoginRequestModel data});
  Future<AuthResponseModel> signUp({required SignupRequestModel data});
  Future<void> forgetPassword({required ForgotPasswordRequestModel data});
  Future<void> resetPassword({required ResetPasswordRequestModel data});
  Future<AuthResponseModel> refreshToken({required RefreshTokenRequestModel data,});
}
