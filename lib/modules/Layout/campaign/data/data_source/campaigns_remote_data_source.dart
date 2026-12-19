import 'package:awn/core/network/endpoints.dart';
import 'package:awn/modules/Layout/campaign/data/data_source/campaigns_data_source_interface.dart';
import 'package:awn/modules/Layout/campaign/data/models/campaigns_model.dart';
import 'package:awn/modules/Layout/campaign/data/models/category_model.dart';

import '../../../../../core/network/api_interface.dart';

class CampaignsRemoteDataSource implements CampaignsDataSourceInterface {
  final ApiInterface _apiInterface;

  CampaignsRemoteDataSource(this._apiInterface);

  @override
  Future<List<CategoryModel>> getCategories({bool includeInactive = false,}) async {
    final response = await _apiInterface.get(
      Endpoints.categories,
      queryParameters: {'includeInactive': includeInactive},
    );

    final List<dynamic> data = response.data;

    return data.map((category) => CategoryModel.fromJson(category)).toList();
  }

  @override
  Future<List<CampaignModel>> getCampaigns({bool? isActive, String? search, int? categoryId, required int page, required int pageSize}) async{
    final response = await _apiInterface.get(
      Endpoints.campaigns,
      queryParameters: {
        'isActive': ?isActive,
       'search': ?search,
        'categoryId': ?categoryId,
        'page': page,
        'pageSize': pageSize,
      },
    );

    final List<dynamic> data = response.data;

    return data
        .map((campaign) => CampaignModel.fromJson(campaign))
        .toList();
  }

}
