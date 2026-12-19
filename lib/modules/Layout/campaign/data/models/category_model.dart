import '../../domain/entities/categories_entity.dart';

class CategoryModel extends CategoryEntity {
  const CategoryModel({
    required super.id,
    required super.name,
    required super.description,
    super.iconUrl,
    required super.isActive,
    required super.sortOrder,
    required super.campaignsCount,
    required super.activeCampaignsCount,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      iconUrl: json['iconUrl'],
      isActive: json['isActive'] ?? false,
      sortOrder: json['sortOrder'] ?? 0,
      campaignsCount: json['campaignsCount'] ?? 0,
      activeCampaignsCount: json['activeCampaignsCount'] ?? 0,
    );
  }
}