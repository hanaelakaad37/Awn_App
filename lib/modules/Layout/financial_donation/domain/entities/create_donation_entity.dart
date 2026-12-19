class CreateDonationEntity {
  final int donationId;
  final double amount;
  final String status;
  final String? paymentUrl;
  final String? clientSecret;
  final String? publicKey;

  const CreateDonationEntity({
    required this.donationId,
    required this.amount,
    required this.status,
    this.paymentUrl,
    this.clientSecret,
    this.publicKey,
  });
}
