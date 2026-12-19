import '../../../../../core/network/api_results.dart';
import '../entities/request_create_donation_entity.dart';
import '../entities/create_donation_entity.dart';
import '../repository/financial_donation_repository.dart';

class CreateDonationUseCase {
  final FinancialDonationRepository repository;
  CreateDonationUseCase(this.repository);

  Future<ApiResults<CreateDonationEntity>> call({required RequestCreateDonationEntity data,}) {
    return repository.createDonation(data: data);
  }
}