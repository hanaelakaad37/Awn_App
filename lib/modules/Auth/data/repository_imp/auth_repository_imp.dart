import 'package:awn/core/failures/api_error_handler.dart';
import 'package:awn/core/failures/server_faliuer.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Auth/domain/entities/forget_password_entity.dart';
import 'package:awn/modules/Auth/domain/entities/login_entity.dart';
import 'package:awn/modules/Auth/domain/entities/reset_password_entity.dart';
import 'package:awn/modules/Auth/domain/entities/signup_entity.dart';
import 'package:awn/modules/Auth/domain/repository/auth_repository.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../../../core/auth_handler/auth_handler_interface.dart';
import '../../../../core/services/FirebaseMessagingService/firebase_messaging_service.dart';
import '../data_source/auth_data_source_interface.dart';
import '../models/forgot_password_request_model.dart';
import '../models/login_request_model.dart';
import '../models/reset_password_request_model.dart';
import '../models/signup_request_model.dart';

class AuthRepositoryImp implements AuthRepository {
  final AuthDataSourceInterface _authDataSourceInterface;

  AuthRepositoryImp(this._authDataSourceInterface);

  @override
  Future<ApiResults<bool>> login({required LoginEntity data}) async {
    try {
      final response = await _authDataSourceInterface.login(
        data: LoginRequestModel(email: data.email, password: data.password),
      );

      final storage = GetIt.I<AuthHandlerInterface>();

      await storage.saveToken(response.token);
      await storage.saveRefreshToken(response.refreshToken);
      await storage.saveTokenExpiry(response.expiresAt.toIso8601String());
      await storage.saveRefreshTokenExpiry(
        response.refreshTokenExpiresAt.toIso8601String(),
      );
      try {
        await FcmServices.instance.registerDeviceToken();
      } catch (e) {
        print('FCM registration failed: $e');
      }

      return ApiResults.success(data: true);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<bool>> signUp({required SignUpEntity data}) async {
    try {
      await _authDataSourceInterface.signUp(
        data: SignupRequestModel(
          fullName: data.fullName,
          email: data.email,
          password: data.password,
          confirmPassword: data.confirmPassword,
          phoneNumber: data.phoneNumber,
        ),
      );

      return ApiResults.success(data: true);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<bool>> forgetPassword({
    required ForgetPasswordEntity data,
  }) async {
    try {
      await _authDataSourceInterface.forgetPassword(
        data: ForgotPasswordRequestModel(email: data.email),
      );

      return ApiResults.success(data: true);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<bool>> resetPassword({
    required ResetPasswordEntity data,
  }) async {
    try {
      await _authDataSourceInterface.resetPassword(
        data: ResetPasswordRequestModel(
          email: data.email,
          code: data.code,
          newPassword: data.newPassword,
        ),
      );

      return ApiResults.success(data: true);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }
}
