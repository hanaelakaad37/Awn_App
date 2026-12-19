import 'package:awn/core/network/api_interface.dart';
import 'package:awn/core/network/endpoints.dart';
import 'package:awn/modules/Layout/items_donation/data/data_source/item_donation_data_source_interface.dart';
import 'package:awn/modules/Layout/items_donation/data/models/request_item_donation_model.dart';
import 'package:awn/modules/Layout/items_donation/data/models/response_item_donation_model.dart';
import 'package:dio/dio.dart';

class ItemDonationRemoteDataSource implements ItemDonationDataSourceInterface{
  final ApiInterface _apiInterface;
  ItemDonationRemoteDataSource(this._apiInterface);
  @override
  Future<ResponseItemDonationModel> addItem({required RequestItemDonationModel data})async {
    final formData = FormData.fromMap({
      ...data.toJson(),
      if (data.imagePath != null && data.imagePath!.isNotEmpty)
        'Image': await MultipartFile.fromFile(data.imagePath!),
    });

    final response = await _apiInterface.post(
      Endpoints.inKindItems,
      body: formData,
    );

    return ResponseItemDonationModel.fromJson(response.data);
  }
}