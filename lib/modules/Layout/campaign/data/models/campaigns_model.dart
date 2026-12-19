import '../../domain/entities/campaigns_entity.dart';

class CampaignModel extends CampaignEntity {
  const CampaignModel({
    required super.id,
    required super.title,
    required super.description,
    required super.targetAmount,
    required super.collectedAmount,
    required super.progressPercentage,
    required super.isActive,
    required super.categoryId,
    required super.categoryName,
    required super.approvedDonationsCount,
    required super.createdAt,
    required super.imageUrl,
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

  factory CampaignModel.fromJson(Map<String, dynamic> json) {
    return CampaignModel(
      id: _parseInt(json['id']),
      title: json['title']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      targetAmount: _parseDouble(json['targetAmount']),
      collectedAmount: _parseDouble(json['collectedAmount']),
      progressPercentage: _parseDouble(json['progressPercentage']),
      isActive: json['isActive'] == true || json['isActive']?.toString() == 'true',
      categoryId: _parseInt(json['categoryId']),
      categoryName: json['categoryName']?.toString() ?? '',
      approvedDonationsCount: _parseInt(json['approvedDonationsCount']),
      createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
    );
  }
}
