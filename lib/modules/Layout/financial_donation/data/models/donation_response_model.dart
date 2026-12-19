import '../../domain/entities/create_donation_entity.dart';

class DonationResponseModel extends CreateDonationEntity {
  const DonationResponseModel({
    required super.donationId,
    required super.amount,
    required super.status,
    super.paymentUrl,
    super.clientSecret,
    super.publicKey,
  });

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  factory DonationResponseModel.fromJson(Map<String, dynamic> json) {
    return DonationResponseModel(
      donationId: _parseInt(json['donationId']),
      amount: _parseDouble(json['amount']),
      status: json['status']?.toString() ?? '',
      paymentUrl: json['paymentUrl']?.toString(),
      clientSecret: json['clientSecret']?.toString(),
      publicKey: json['publicKey']?.toString(),
    );
  }
}
