import 'package:awn/core/failures/api_error_handler.dart';
import 'package:awn/core/failures/server_faliuer.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/profile/data/data_source/profile_local_data_source.dart';
import 'package:awn/modules/Layout/profile/domain/repository/profile_repository.dart';
import 'package:dio/dio.dart';

import '../../../../../core/services/FirebaseMessagingService/firebase_messaging_service.dart';
import '../../domain/entities/donation_summary_entity.dart';
import '../../domain/entities/profile_entity.dart';
import '../data_source/profile_data_source_interface.dart';
import '../models/edit_profile_request_model.dart';

class ProfileRepositoryImp implements ProfileRepository {
  final ProfileDataSourceInterface _profileDataSourceInterface;
  final ProfileLocalDataSource _profileLocalDataSource;

  ProfileRepositoryImp(
    this._profileDataSourceInterface,
    this._profileLocalDataSource,
  );

  @override
  ProfileEntity? getCachedProfile() {
    return _profileLocalDataSource.getCachedProfile();
  }

  @override
  Future<ApiResults<ProfileEntity>> getProfile() async {
    try {
      final response = await _profileDataSourceInterface.getProfile();
      await _profileLocalDataSource.cacheProfile(response);
      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<ProfileEntity>> editProfile({
    required ProfileEntity data,
  }) async {
    try {
      final request = UpdateProfileRequestModel(
        fullName: data.fullName,
        email: data.email,
        phoneNumber: data.phoneNumber,
      );
      final response = await _profileDataSourceInterface.updateProfile(
        data: request,
      );
      await _profileLocalDataSource.cacheProfile(response);
      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<bool>> logout({required String refreshToken}) async {
    try {
      try {
        await FcmServices.instance.unregisterCurrentDeviceToken();
      } catch (e) {
        print('FCM unregister failed: $e');
      }

      await _profileDataSourceInterface.logout(refreshToken: refreshToken);

      await _profileLocalDataSource.clearCachedProfile();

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
  Future<ApiResults<ProfileEntity>> addImage({required String imgPath}) async {
    try {
      final response = await _profileDataSourceInterface.addImg(
        imgPath: imgPath,
      );
      await _profileLocalDataSource.cacheProfile(response);
      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<ProfileEntity>> deleteImage() async {
    try {
      final response = await _profileDataSourceInterface.deleteImg();
      await _profileLocalDataSource.cacheProfile(response);
      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<DonationSummaryEntity>> getDonationSummary({
    required int userId,
    required int year,
    required int month,
  }) async {
    try {
      final response = await _profileDataSourceInterface.getDonationSummary(
        userId: userId,
        year: year,
        month: month,
      );

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }
}
