import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/request_item_donation_entity.dart';

abstract class ItemDonationRepository {
  Future<ApiResults<ItemDonationEntity>> addItem({required RequestItemDonationEntity data,});
}
