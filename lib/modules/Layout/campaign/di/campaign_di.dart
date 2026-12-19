import 'package:awn/modules/Layout/campaign/data/data_source/campaigns_remote_data_source.dart';
import 'package:awn/modules/Layout/campaign/data/repository_imp/campaigns_repository_imp.dart';
import 'package:awn/modules/Layout/campaign/domain/use_cases/get_campaigns_use_case.dart';
import 'package:awn/modules/Layout/campaign/domain/use_cases/get_categories_use_case.dart';

import '../../../../core/di/app_di.dart';
import '../../../../core/network/dio_api_client.dart';

class CampaignDi {
  static void setUp() {
    getIt
      ..registerLazySingleton(
        () => CampaignsRemoteDataSource(getIt<DioApiClient>()),
      )
      ..registerLazySingleton(
        () => CampaignsRepositoryImp(getIt<CampaignsRemoteDataSource>()),
      )
      ..registerLazySingleton(
        () => GetCategoriesUseCase(getIt<CampaignsRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => GetCampaignsUseCase(getIt<CampaignsRepositoryImp>()),
    );
  }
}
