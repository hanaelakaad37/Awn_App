class RequestItemDonationEntity {
  final String title;
  final String description;
  final String category;
  final int? campaignId;
  final String? imagePath;

  RequestItemDonationEntity({
    required this.title,
    required this.description,
    required this.category,
    this.campaignId,
    this.imagePath,
  });
}