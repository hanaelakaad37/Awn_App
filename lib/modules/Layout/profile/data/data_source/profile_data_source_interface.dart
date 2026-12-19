import 'package:awn/modules/Layout/profile/data/models/profile_model.dart';

import '../models/donation_summary_model.dart';
import '../models/edit_profile_request_model.dart';

abstract class ProfileDataSourceInterface {
  Future<ProfileModel> getProfile();
  Future<void> logout({required String refreshToken});
  Future<ProfileModel> updateProfile({required UpdateProfileRequestModel data});
  Future<ProfileModel> addImg({required String imgPath});
  Future<ProfileModel> deleteImg();
  Future<DonationSummaryModel> getDonationSummary({
    required int userId,
    required int year,
    required int month,
  });
}
