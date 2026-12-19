import 'package:awn/core/network/endpoints.dart';
import 'package:awn/modules/Auth/data/data_source/auth_data_source_interface.dart';
import 'package:awn/modules/Auth/data/models/auth_response_model.dart';
import 'package:awn/modules/Auth/data/models/forgot_password_request_model.dart';
import 'package:awn/modules/Auth/data/models/login_request_model.dart';
import 'package:awn/modules/Auth/data/models/refresh_token_request_model.dart';
import 'package:awn/modules/Auth/data/models/reset_password_request_model.dart';
import 'package:awn/modules/Auth/data/models/signup_request_model.dart';

import '../../../../core/network/api_interface.dart';


class AuthRemoteDataSource implements AuthDataSourceInterface {
  final ApiInterface _apiInterface;

  AuthRemoteDataSource(this._apiInterface);

  @override
  Future<AuthResponseModel> login({required LoginRequestModel data}) async {
    final response = await _apiInterface.post(
      Endpoints.login,
      body: data.toJson(),
    );

    return AuthResponseModel.fromJson(Map<String, dynamic>.from(response.data));
  }

  @override
  Future<AuthResponseModel> signUp({required SignupRequestModel data}) async {
    final response = await _apiInterface.post(
      Endpoints.signUp,
      body: data.toJson(),
    );

    return AuthResponseModel.fromJson(Map<String, dynamic>.from(response.data));
  }

  @override
  Future<void> forgetPassword({required ForgotPasswordRequestModel data}) async{
    final response = await _apiInterface.post(
      Endpoints.forgetPassword,
      body: data.toJson(),
    );
  }

  @override
  Future<void> resetPassword({required ResetPasswordRequestModel data}) async{
    final response = await _apiInterface.post(
      Endpoints.resetPassword,
      body: data.toJson(),
    );
  }

  @override
  Future<AuthResponseModel> refreshToken({
    required RefreshTokenRequestModel data,
  }) async {
    final response = await _apiInterface.post(
      Endpoints.refreshToken,
      body: data.toJson(),
    );

    return AuthResponseModel.fromJson(response.data);
  }
}
