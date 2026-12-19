import 'package:awn/core/network/endpoints.dart';
import 'package:awn/modules/Layout/profile/data/data_source/profile_data_source_interface.dart';
import 'package:awn/modules/Layout/profile/data/models/edit_profile_request_model.dart';
import 'package:awn/modules/Layout/profile/data/models/profile_model.dart';
import 'package:dio/dio.dart';

import '../../../../../core/network/api_interface.dart';
import '../models/donation_summary_model.dart';

class ProfileRemoteDataSource implements ProfileDataSourceInterface {
  final ApiInterface _apiInterface;
  ProfileRemoteDataSource(this._apiInterface);

  @override
  Future<ProfileModel> getProfile() async {
    final response = await _apiInterface.get(Endpoints.profileData);

    return ProfileModel.fromJson(response.data);
  }

  @override
  Future<void> logout({required String refreshToken}) async {
    await _apiInterface.post(
      Endpoints.logout,
      body: {'refreshToken': refreshToken},
    );
  }

  @override
  Future<ProfileModel> updateProfile({
    required UpdateProfileRequestModel data,
  }) async {
    final response = await _apiInterface.put(
      Endpoints.profileData,
      body: data.toJson(),
    );

    return ProfileModel.fromJson(response.data);
  }

  @override
  Future<ProfileModel> addImg({required String imgPath}) async {
    final formData = FormData.fromMap({
      'Image': await MultipartFile.fromFile(imgPath),
    });

    final response = await _apiInterface.post(
      Endpoints.profileImg,
      body: formData,
    );

    return ProfileModel.fromJson(response.data);
  }

  @override
  Future<ProfileModel> deleteImg() async {
    final response = await _apiInterface.delete(Endpoints.profileImg);
    return ProfileModel.fromJson(response.data);
  }

  @override
  Future<DonationSummaryModel> getDonationSummary({
    required int userId,
    required int year,
    required int month,
  }) async {
    final response = await _apiInterface.get(
      '${Endpoints.donations}/user/$userId/summary',
      queryParameters: {'year': year, 'month': month},
    );

    return DonationSummaryModel.fromJson(response.data);
  }
}
