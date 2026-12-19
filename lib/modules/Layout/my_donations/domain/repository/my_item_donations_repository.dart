import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';

abstract class MyItemDonationsRepository {

  Future<ApiResults<List<ItemDonationEntity>>> getMyItemDonations({
    required int userId,
    required int page,
    required int pageSize,
  });
}
