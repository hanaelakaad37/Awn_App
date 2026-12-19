import 'package:awn/modules/Layout/items_donation/data/models/request_item_donation_model.dart';
import 'package:awn/modules/Layout/items_donation/data/models/response_item_donation_model.dart';

abstract class ItemDonationDataSourceInterface {
  Future<ResponseItemDonationModel> addItem({required RequestItemDonationModel data});

}