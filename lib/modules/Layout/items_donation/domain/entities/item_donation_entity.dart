class ItemDonationEntity {
  final int id;
  final int userId;
  final String donorName;
  final int? campaignId;
  final String? campaignTitle;
  final String title;
  final String description;
  final String category;
  final String? imageUrl;
  final String status;
  final int statusCode;
  final int? assignedBeneficiaryId;
  final String? assignedBeneficiaryName;
  final DateTime? createdAt;

  const ItemDonationEntity({
    required this.id,
    required this.userId,
    required this.donorName,
    this.campaignId,
    this.campaignTitle,
    required this.title,
    required this.description,
    required this.category,
    this.imageUrl,
    required this.status,
    required this.statusCode,
    this.assignedBeneficiaryId,
    this.assignedBeneficiaryName,
    this.createdAt,
  });
}