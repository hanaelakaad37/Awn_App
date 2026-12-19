import 'package:awn/modules/Layout/items_donation/domain/entities/request_item_donation_entity.dart';
import 'package:awn/modules/Layout/items_donation/domain/repository/item_donation_repository.dart';

import '../../../../../core/network/api_results.dart';
import '../entities/item_donation_entity.dart';

class ItemDonationUseCase {
  final ItemDonationRepository _itemDonationRepository;
  ItemDonationUseCase(this._itemDonationRepository);

  Future<ApiResults<ItemDonationEntity>> call({required RequestItemDonationEntity data})async{
    return await _itemDonationRepository.addItem(data: data);
}
}