import 'package:awn/core/network/api_interface.dart';
import 'package:awn/core/network/endpoints.dart';
import 'package:awn/modules/Layout/items_donation/data/models/response_item_donation_model.dart';

import 'my_item_donations_data_source_interface.dart';

class MyItemDonationsRemoteDataSource implements MyItemDonationsDataSourceInterface {
  final ApiInterface _apiInterface;
  MyItemDonationsRemoteDataSource(this._apiInterface);

  @override
  Future<List<ResponseItemDonationModel>> getMyItemDonations({
    required int userId,
    required int page,
    required int pageSize,
  }) async {
    final response = await _apiInterface.get(
      '${Endpoints.myItemDonations}/$userId',
      queryParameters: {
        'page': page,
        'pageSize': pageSize},
    );

    final List<dynamic> data = response.data;
    return data.map((donation) => ResponseItemDonationModel.fromJson(donation)).toList();
  }
}
