import 'package:awn/modules/Layout/campaign/domain/entities/categories_entity.dart';
import 'package:awn/modules/Layout/campaign/domain/repository/campaigns_repository.dart';

import '../../../../../core/network/api_results.dart';

class GetCategoriesUseCase {
  final CampaignsRepository _campaignsRepository;
  GetCategoriesUseCase(this._campaignsRepository);

  Future<ApiResults<List<CategoryEntity>>> call({bool includeInactive = false,}) async {
    return await _campaignsRepository.getCategories();
  }
}
