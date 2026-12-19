import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import '../repository/my_item_donations_repository.dart';

class GetMyItemDonationsUseCase {
  final MyItemDonationsRepository _repository;

  GetMyItemDonationsUseCase(this._repository);

  Future<ApiResults<List<ItemDonationEntity>>> call({
    required int userId,
    required int page,
    required int pageSize,
  }) {
    return _repository.getMyItemDonations(
      userId: userId,
      page: page,
      pageSize: pageSize,
    );
  }
}
