import 'package:awn/modules/Layout/items_donation/data/data_source/item_donation_remote_data_source.dart';
import 'package:awn/modules/Layout/items_donation/data/repository_imp/item_donation_repository_imp.dart';
import 'package:awn/modules/Layout/items_donation/domain/use_cases/item_donation_use_case.dart';

import '../../../../core/di/app_di.dart';
import '../../../../core/network/dio_api_client.dart';
import '../presenation/manager/item_donation_bloc.dart';

class ItemDonationDi {
  static void setUp() {
    getIt
      ..registerLazySingleton(
        () => ItemDonationRemoteDataSource(getIt<DioApiClient>()),
      )
      ..registerLazySingleton(
        () => ItemDonationRepositoryImp(getIt<ItemDonationRemoteDataSource>()),
      )
      ..registerLazySingleton(
        () => ItemDonationUseCase(getIt<ItemDonationRepositoryImp>()),
      )
      ..registerFactory(() => ItemDonationBloc());
  }
}
