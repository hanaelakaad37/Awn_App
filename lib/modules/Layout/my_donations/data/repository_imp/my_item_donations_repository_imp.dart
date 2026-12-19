import 'package:awn/core/failures/api_error_handler.dart';
import 'package:awn/core/failures/server_faliuer.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:dio/dio.dart';

import '../../domain/repository/my_item_donations_repository.dart';
import '../data_source/my_item_donations_data_source_interface.dart';

class MyItemDonationsRepositoryImp implements MyItemDonationsRepository {
  final MyItemDonationsDataSourceInterface _myItemDonationsDataSourceInterface;
  MyItemDonationsRepositoryImp(this._myItemDonationsDataSourceInterface);

  @override
  Future<ApiResults<List<ItemDonationEntity>>> getMyItemDonations({
    required int userId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final response = await _myItemDonationsDataSourceInterface
          .getMyItemDonations(userId: userId, page: page, pageSize: pageSize);

      return ApiResults.success(data: List<ItemDonationEntity>.from(response));
    } on DioException catch (error) {
      return ApiResults.failure(
        exception: ApiErrorHandler.handle(
          error,
          defaultMessage: 'حدث خطأ أثناء تحميل تبرعاتك',
        ),
      );
    } catch (error) {
      return ApiResults.failure(
        exception: ServerFailure(statusCode: '500', message: error.toString()),
      );
    }
  }
}
