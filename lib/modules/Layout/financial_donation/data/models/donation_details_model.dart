import '../../domain/entities/donation_details_entity.dart';

class DonationDetailsModel extends DonationDetailsEntity {
  const DonationDetailsModel({
    required super.id,
    required super.userId,
    required super.donorName,
    super.campaignId,
    super.campaignTitle,
    required super.isGeneral,
    required super.amount,
    required super.paymentMethod,
    required super.status,
    super.paymobOrderId,
    super.paymobTransactionId,
    required super.createdAt,
  });

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }

  static int? _parseNullableInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  factory DonationDetailsModel.fromJson(Map<String, dynamic> json) {
    return DonationDetailsModel(
      id: _parseInt(json['id']),
      userId: _parseInt(json['userId']),
      donorName: json['donorName']?.toString() ?? '',
      campaignId: _parseNullableInt(json['campaignId']),
      campaignTitle: json['campaignTitle']?.toString(),
      isGeneral: json['isGeneral'] == true || json['isGeneral']?.toString() == 'true',
      amount: _parseDouble(json['amount']),
      paymentMethod: _parseInt(json['paymentMethod']),
      status: json['status']?.toString() ?? '',
      paymobOrderId: json['paymobOrderId']?.toString(),
      paymobTransactionId: json['paymobTransactionId']?.toString(),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}
