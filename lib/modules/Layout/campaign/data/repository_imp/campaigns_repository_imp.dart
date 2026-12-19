import 'package:awn/core/failures/api_error_handler.dart';
import 'package:awn/modules/Layout/campaign/data/data_source/campaigns_data_source_interface.dart';
import 'package:awn/modules/Layout/campaign/domain/entities/campaigns_entity.dart';
import 'package:awn/modules/Layout/campaign/domain/repository/campaigns_repository.dart';
import 'package:dio/dio.dart';

import '../../../../../core/failures/server_faliuer.dart';
import '../../../../../core/network/api_results.dart';
import '../../domain/entities/categories_entity.dart';

class CampaignsRepositoryImp implements CampaignsRepository {
  final CampaignsDataSourceInterface _campaignsDataSourceInterface;

  CampaignsRepositoryImp(this._campaignsDataSourceInterface);

  @override
  Future<ApiResults<List<CategoryEntity>>> getCategories({
    bool includeInactive = false,
  }) async {
    try {
      final response = await _campaignsDataSourceInterface.getCategories(
        includeInactive: includeInactive,
      );

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }

  @override
  Future<ApiResults<List<CampaignEntity>>> getCampaigns({
    bool? isActive,
    String? search,
    int? categoryId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await _campaignsDataSourceInterface.getCampaigns(
        isActive: isActive,
        search: search,
        categoryId: categoryId,
        page: page,
        pageSize: pageSize,
      );

      return ApiResults.success(data: response);
    } on DioException catch (error) {
      return ApiResults.failure(exception: ApiErrorHandler.handle(error));
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }
}
