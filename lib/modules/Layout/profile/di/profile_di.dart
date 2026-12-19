import 'package:awn/modules/Layout/profile/data/data_source/profile_local_data_source.dart';
import 'package:awn/modules/Layout/profile/data/data_source/profile_remote_data_source.dart';
import 'package:awn/modules/Layout/profile/data/repository_imp/profile_repository_imp.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/add_img_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/delete_image_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/edit_profile_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/get_cached_profile_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/get_profile_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/get_donation_summary_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/logout_use_case.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:awn/modules/Layout/campaign/presentation/manager/campaigns_bloc.dart';

import '../../../../core/di/app_di.dart';
import '../../../../core/network/dio_api_client.dart';

class ProfileDi {
  static void setUp() {
    getIt
      ..registerLazySingleton(
        () => ProfileLocalDataSource(getIt<SharedPreferences>()),
      )
      ..registerLazySingleton(
        () => ProfileRemoteDataSource(getIt<DioApiClient>()),
      )
      ..registerLazySingleton(
        () => ProfileRepositoryImp(
          getIt<ProfileRemoteDataSource>(),
          getIt<ProfileLocalDataSource>(),
        ),
      )
      ..registerLazySingleton(
        () => GetProfileUseCase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => GetCachedProfileUseCase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => GetDonationSummaryUseCase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => EditProfileUseCase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => LogoutUseCase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => AddImgUsecase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => DeleteImageUseCase(getIt<ProfileRepositoryImp>()),
      )
      ..registerLazySingleton(
        () => ProfileBloc(),
      )
      ..registerFactory(
        () => CampaignsBloc(),
      );
  }
}
