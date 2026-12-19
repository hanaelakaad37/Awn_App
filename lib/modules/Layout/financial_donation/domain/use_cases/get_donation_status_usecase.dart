import '../../../../../core/network/api_results.dart';
import '../entities/donation_details_entity.dart';
import '../repository/financial_donation_repository.dart';

class GetDonationDetailsUseCase {
  final FinancialDonationRepository repository;
  GetDonationDetailsUseCase(this.repository);

  Future<ApiResults<DonationDetailsEntity>> call({required int donationId,}) {
    return repository.getDonationDetails(donationId: donationId);
  }
}