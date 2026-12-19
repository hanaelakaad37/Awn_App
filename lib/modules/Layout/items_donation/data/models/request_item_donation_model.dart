import 'package:awn/modules/Layout/items_donation/domain/entities/request_item_donation_entity.dart';

class RequestItemDonationModel extends RequestItemDonationEntity {
  RequestItemDonationModel({
    required super.title,
    required super.description,
    required super.category,
    super.campaignId,
    super.imagePath,
  });



  Map<String, dynamic> toJson() {
    return {
      'Title': title,
      'Description': description,
      'Category': category,
      'CampaignId': campaignId?.toString() ?? '',
      'ImageUrl': '',
    };
  }
}
