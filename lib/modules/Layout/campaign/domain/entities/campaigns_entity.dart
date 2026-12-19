class CampaignEntity {
  final int id;
  final String title;
  final String description;
  final double targetAmount;
  final double collectedAmount;
  final double progressPercentage;
  final bool isActive;
  final int categoryId;
  final String categoryName;
  final int approvedDonationsCount;
  final DateTime createdAt;
  final String  imageUrl;

  const CampaignEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.targetAmount,
    required this.collectedAmount,
    required this.progressPercentage,
    required this.isActive,
    required this.categoryId,
    required this.categoryName,
    required this.approvedDonationsCount,
    required this.createdAt,
    required this.imageUrl
  });
}