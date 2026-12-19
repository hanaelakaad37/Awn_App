import '../../../../core/di/app_di.dart';
import '../../../../core/network/dio_api_client.dart';

import '../data/data_source/notification_remote_data_source.dart';
import '../data/data_source/notification_remote_data_source_impl.dart';
import '../data/repository_imp/notification_repository_impl.dart';

import '../domain/repository/notification_repository.dart';
import '../domain/use_cases/get_notifications_usecase.dart';
import '../domain/use_cases/get_unread_count_usecase.dart';
import '../domain/use_cases/mark_all_notifications_as_read_usecase.dart';
import '../domain/use_cases/mark_notification_as_read_usecase.dart';
import '../domain/use_cases/register_fcm_token_use_case.dart';
import '../domain/use_cases/unregister_fcm_token_use_case.dart';

import '../presentation/manager/notification_bloc.dart';

class NotificationDi {
  static void setUp() {
    getIt
      ..registerLazySingleton<NotificationRemoteDataSource>(
        () => NotificationRemoteDataSourceImpl(getIt<DioApiClient>()),
      )
      ..registerLazySingleton<NotificationRepository>(
        () => NotificationRepositoryImpl(getIt<NotificationRemoteDataSource>()),
      )
      ..registerLazySingleton(
        () => GetNotificationsUseCase(getIt<NotificationRepository>()),
      )
      ..registerLazySingleton(
        () => GetUnreadCountUseCase(getIt<NotificationRepository>()),
      )
      ..registerLazySingleton(
        () => MarkNotificationAsReadUseCase(getIt<NotificationRepository>()),
      )
      ..registerLazySingleton(
        () =>
            MarkAllNotificationsAsReadUseCase(getIt<NotificationRepository>()),
      )
      ..registerLazySingleton(
        () => RegisterFcmTokenUseCase(getIt<NotificationRepository>()),
      )
      ..registerLazySingleton(
        () => UnregisterFcmTokenUseCase(getIt<NotificationRepository>()),
      )
      ..registerFactory<NotificationBloc>(() => NotificationBloc());
  }
}
