import 'package:awn/core/network/api_results.dart';

import '../entities/donation_summary_entity.dart';
import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  ProfileEntity? getCachedProfile();
  Future<ApiResults<ProfileEntity>> getProfile();
  Future<ApiResults<bool>> logout({required String refreshToken});
  Future<ApiResults<ProfileEntity>> editProfile({required ProfileEntity data});
  Future<ApiResults<ProfileEntity>> addImage({required String imgPath});
  Future<ApiResults<ProfileEntity>> deleteImage();
  Future<ApiResults<DonationSummaryEntity>> getDonationSummary({
    required int userId,
    required int year,
    required int month,
  });
}
