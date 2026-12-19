class CategoryEntity {
  final int id;
  final String name;
  final String description;
  final String? iconUrl;
  final bool isActive;
  final int sortOrder;
  final int campaignsCount;
  final int activeCampaignsCount;

  const CategoryEntity({
    required this.id,
    required this.name,
    required this.description,
    this.iconUrl,
    required this.isActive,
    required this.sortOrder,
    required this.campaignsCount,
    required this.activeCampaignsCount,
  });
}