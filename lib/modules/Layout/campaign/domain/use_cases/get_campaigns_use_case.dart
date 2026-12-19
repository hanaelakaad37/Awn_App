import 'package:awn/modules/Layout/campaign/domain/entities/campaigns_entity.dart';

import '../../../../../core/network/api_results.dart';
import '../repository/campaigns_repository.dart';


class GetCampaignsUseCase {
  final CampaignsRepository _campaignsRepository;
  GetCampaignsUseCase(this._campaignsRepository);

  Future<ApiResults<List<CampaignEntity>>> call({
    bool? isActive,
    String? search,
    int? categoryId,
    required int page,
    required int pageSize,
  }) {
    return _campaignsRepository.getCampaigns(
      isActive: isActive,
      search: search,
      categoryId: categoryId,
      page: page,
      pageSize: pageSize,
    );
  }
}
