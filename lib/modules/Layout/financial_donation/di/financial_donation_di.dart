
import '../../../../core/di/app_di.dart';
import '../../../../core/network/dio_api_client.dart';
import '../data/data_source/financial_donation_remote_data_source.dart';
import '../data/repository_imp/financial_donation_repository_impl.dart';
import '../domain/use_cases/create_donation_usecase.dart';
import '../domain/use_cases/get_donation_status_usecase.dart';
import '../presentation/manager/financial_donation_bloc.dart';

class FinancialDonationDi {
  static void setUp() {
    getIt
      ..registerLazySingleton(
            () => FinancialDonationRemoteDataSource(getIt<DioApiClient>(),),
      )
      ..registerLazySingleton(
            () => FinancialDonationRepositoryImpl(getIt<FinancialDonationRemoteDataSource>(),
        ),
      )
      ..registerLazySingleton(
            () => CreateDonationUseCase(getIt<FinancialDonationRepositoryImpl>(),),
      )
      ..registerLazySingleton(
            () => GetDonationDetailsUseCase(getIt<FinancialDonationRepositoryImpl>(),),
      )..registerFactory(
          () => FinancialDonationBloc(),

      );
  }
}
