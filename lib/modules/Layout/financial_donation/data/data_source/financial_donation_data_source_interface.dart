import '../models/create_donation_request_model.dart';
import '../models/donation_response_model.dart';
import '../models/donation_details_model.dart';

abstract class FinancialDonationDataSourceInterface {

  Future<DonationResponseModel> createDonation({required CreateDonationRequestModel data,});
  Future<DonationDetailsModel> getDonationDetails({required int donationId});
}
