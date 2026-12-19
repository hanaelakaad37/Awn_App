class DonationDetailsEntity {
  final int id;
  final int userId;
  final String donorName;
  final int? campaignId;
  final String? campaignTitle;
  final bool isGeneral;
  final double amount;
  final int paymentMethod;
  final String status;
  final String? paymobOrderId;
  final String? paymobTransactionId;
  final DateTime createdAt;

  const DonationDetailsEntity({
    required this.id,
    required this.userId,
    required this.donorName,
    this.campaignId,
    this.campaignTitle,
    required this.isGeneral,
    required this.amount,
    required this.paymentMethod,
    required this.status,
    this.paymobOrderId,
    this.paymobTransactionId,
    required this.createdAt,
  });
}
