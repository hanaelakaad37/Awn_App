import '../../../../core/di/app_di.dart';
import '../../../../core/network/dio_api_client.dart';
import '../data/data_source/my_item_donations_data_source_interface.dart';
import '../data/data_source/my_item_donations_remote_data_source.dart';
import '../data/repository_imp/my_item_donations_repository_imp.dart';
import '../domain/repository/my_item_donations_repository.dart';
import '../domain/use_cases/get_my_item_donations_use_case.dart';
import '../presentation/manager/my_item_donation_bloc.dart';


class MyItemDonationsDi {
  static void setUp() {
    getIt
      ..registerLazySingleton<MyItemDonationsDataSourceInterface>(
            () => MyItemDonationsRemoteDataSource(
          getIt<DioApiClient>(),
        ),
      )
      ..registerLazySingleton<MyItemDonationsRepository>(
            () => MyItemDonationsRepositoryImp(
          getIt<MyItemDonationsDataSourceInterface>(),
        ),
      )
      ..registerLazySingleton(
            () => GetMyItemDonationsUseCase(
          getIt<MyItemDonationsRepository>(),
        )
      )..registerFactory(
          () => MyItemDonationBloc(),
    );
  }
}
