import 'package:awn/core/failures/api_error_handler.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/request_item_donation_entity.dart';
import 'package:awn/modules/Layout/items_donation/domain/repository/item_donation_repository.dart';
import 'package:dio/dio.dart';

import '../../../../../core/failures/server_faliuer.dart';
import '../data_source/item_donation_data_source_interface.dart';
import '../models/request_item_donation_model.dart';

class ItemDonationRepositoryImp implements ItemDonationRepository {
  final ItemDonationDataSourceInterface _itemDonationDataSourceInterface;

  ItemDonationRepositoryImp(this._itemDonationDataSourceInterface);

  @override
  Future<ApiResults<ItemDonationEntity>> addItem({
    required RequestItemDonationEntity data,
  }) async {
    try {
      final request = RequestItemDonationModel(
        title: data.title,
        description: data.description,
        category: data.category,
        campaignId: data.campaignId,
        imagePath: data.imagePath,
      );

      final response = await _itemDonationDataSourceInterface.addItem(
        data: request,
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
