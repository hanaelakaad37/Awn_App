import 'package:awn/modules/Auth/data/data_source/auth_remote_data_source.dart';
import 'package:awn/modules/Auth/data/repository_imp/auth_repository_imp.dart';
import 'package:awn/modules/Auth/domain/use_cases/forget_password_use_case.dart';
import 'package:awn/modules/Auth/domain/use_cases/login_use_case.dart';
import 'package:awn/modules/Auth/domain/use_cases/reset_password_use_case.dart';
import 'package:awn/modules/Auth/domain/use_cases/signup_use_case.dart';
import '../../../core/di/app_di.dart';
import 'package:awn/core/network/dio_api_client.dart';


class AuthDi {
  static  void setUp(){

    getIt
      ..registerLazySingleton(
            ()=> AuthRemoteDataSource(getIt<DioApiClient>()),
      )
      ..registerLazySingleton(
            ()=>AuthRepositoryImp(getIt<AuthRemoteDataSource>()),
      )
      ..registerLazySingleton(
            ()=> SignupUseCase(getIt<AuthRepositoryImp>()),

      )
      ..registerLazySingleton(
            ()=> LoginUseCase(getIt<AuthRepositoryImp>()),

      )
      ..registerLazySingleton(
            ()=> ForgetPasswordUseCase(getIt<AuthRepositoryImp>()),

      )   ..registerLazySingleton(
          ()=> ResetPasswordUseCase(getIt<AuthRepositoryImp>()),

    )
    ;


  }


}