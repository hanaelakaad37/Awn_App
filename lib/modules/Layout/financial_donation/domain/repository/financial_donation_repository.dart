import '../../../../../core/network/api_results.dart';
import '../entities/create_donation_entity.dart';
import '../entities/donation_details_entity.dart';
import '../entities/request_create_donation_entity.dart';

abstract class FinancialDonationRepository {
  Future<ApiResults<CreateDonationEntity>> createDonation({
    required RequestCreateDonationEntity data,
  });

  Future<ApiResults<DonationDetailsEntity>> getDonationDetails({
    required int donationId,
  });
}