import '../../domain/entities/request_create_donation_entity.dart';

class CreateDonationRequestModel extends RequestCreateDonationEntity {
  const CreateDonationRequestModel({
    required super.amount,
    super.campaignId,
    super.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'campaignId': campaignId,
      'paymentMethod': paymentMethod,
    };
  }
}