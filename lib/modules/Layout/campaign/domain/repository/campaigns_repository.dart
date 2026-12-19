import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/campaign/domain/entities/categories_entity.dart';

import '../entities/campaigns_entity.dart';

abstract class CampaignsRepository {
  Future<ApiResults<List<CategoryEntity>>> getCategories({ bool includeInactive = false});
  Future<ApiResults<List<CampaignEntity>>> getCampaigns({
    bool? isActive,
    String? search,
    int? categoryId,
    required int page,
    required int pageSize,
  });
}