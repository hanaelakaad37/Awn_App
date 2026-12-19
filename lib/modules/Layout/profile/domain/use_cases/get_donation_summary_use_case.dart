import '../repository/profile_repository.dart';
import '../entities/donation_summary_entity.dart';
import '../../../../../core/network/api_results.dart';

class GetDonationSummaryUseCase {
  final ProfileRepository _repository;
  GetDonationSummaryUseCase(this._repository);

  Future<ApiResults<DonationSummaryEntity>> call({
    required int userId,
    required int year,
    required int month,
  }) {
    return _repository.getDonationSummary(
      userId: userId,
      year: year,
      month: month,
    );
  }
}
