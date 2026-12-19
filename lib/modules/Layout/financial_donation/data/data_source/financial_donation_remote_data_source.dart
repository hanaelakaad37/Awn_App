import '../../../../../core/network/api_interface.dart';
import '../../../../../core/network/endpoints.dart';
import '../models/create_donation_request_model.dart';
import '../models/donation_response_model.dart';
import '../models/donation_details_model.dart';
import 'financial_donation_data_source_interface.dart';

class FinancialDonationRemoteDataSource implements FinancialDonationDataSourceInterface {
  final ApiInterface _apiInterface;
  FinancialDonationRemoteDataSource(this._apiInterface);

  @override
  Future<DonationResponseModel> createDonation({required CreateDonationRequestModel data,}) async {
    final response = await _apiInterface.post(
      Endpoints.payment,
      body: data.toJson(),
    );

    return DonationResponseModel.fromJson(response.data);
  }

  @override
  Future<DonationDetailsModel> getDonationDetails({required int donationId,}) async {
    final response = await _apiInterface.get(
      '${Endpoints.payment}/$donationId',
    );

    return DonationDetailsModel.fromJson(response.data);
  }
}
