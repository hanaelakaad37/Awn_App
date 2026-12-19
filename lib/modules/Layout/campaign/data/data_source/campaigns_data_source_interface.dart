import 'package:awn/modules/Layout/campaign/data/models/category_model.dart';

import '../models/campaigns_model.dart';

abstract class CampaignsDataSourceInterface {
  Future<List<CategoryModel>> getCategories({bool includeInactive = false});
  Future<List<CampaignModel>> getCampaigns({
    bool? isActive,
    String? search,
    int? categoryId,
    required int page,
    required int pageSize,
  });
}
