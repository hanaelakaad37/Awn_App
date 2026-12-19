import 'package:awn/modules/Layout/items_donation/data/models/response_item_donation_model.dart';

abstract class MyItemDonationsDataSourceInterface {
  Future<List<ResponseItemDonationModel>> getMyItemDonations({
    required int userId,
    required int page,
    required int pageSize,
  });
}
