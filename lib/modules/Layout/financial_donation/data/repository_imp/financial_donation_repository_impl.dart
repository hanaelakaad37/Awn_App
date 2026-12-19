import 'package:awn/core/failures/api_error_handler.dart';
import 'package:dio/dio.dart';

import '../../../../../core/failures/server_faliuer.dart';
import '../../../../../core/network/api_results.dart';
import '../../domain/entities/request_create_donation_entity.dart';
import '../../domain/entities/create_donation_entity.dart';
import '../../domain/entities/donation_details_entity.dart';
import '../../domain/repository/financial_donation_repository.dart';
import '../data_source/financial_donation_data_source_interface.dart';
import '../models/create_donation_request_model.dart';

class FinancialDonationRepositoryImpl implements FinancialDonationRepository {
  final FinancialDonationDataSourceInterface _financialDonationDataSourceInterface;
  FinancialDonationRepositoryImpl(this._financialDonationDataSourceInterface);

  @override
  Future<ApiResults<CreateDonationEntity>> createDonation({
    required RequestCreateDonationEntity data,
  }) async {
    try {
      final requestModel = CreateDonationRequestModel(
        amount: data.amount,
        campaignId: data.campaignId,
        paymentMethod: data.paymentMethod,
      );

      final response = await _financialDonationDataSourceInterface
          .createDonation(data: requestModel);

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
  Future<ApiResults<DonationDetailsEntity>> getDonationDetails({
    required int donationId,
  }) async {
    try {
      final response = await _financialDonationDataSourceInterface
          .getDonationDetails(donationId: donationId);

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
