class RequestCreateDonationEntity {
  final double amount;
  final int? campaignId;
  final int paymentMethod;

  const RequestCreateDonationEntity({
    required this.amount,
    this.campaignId,
    this.paymentMethod = 3,
  });
}