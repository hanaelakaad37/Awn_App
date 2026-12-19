import 'package:awn/modules/Layout/campaign/di/campaign_di.dart';
import 'package:awn/modules/Layout/my_donations/di/my_item_donations_di.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../modules/Auth/di/auth_di.dart';
import '../../modules/Layout/financial_donation/di/financial_donation_di.dart';
import '../../modules/Layout/items_donation/di/item_donation_di.dart';
import '../../modules/Layout/notification/di/notification_di.dart';
import '../../modules/Layout/profile/di/profile_di.dart';
import '../auth_handler/auth_handler_interface.dart';
import '../auth_handler/auth_handler_imp.dart';
import '../auth_handler/auth_session_manager.dart';
import '../network/dio_api_client.dart';

var getIt = GetIt.instance;

class AppDi {
  static void init(SharedPreferences sharedPreferences) {
    getIt.registerSingleton<SharedPreferences>(sharedPreferences);

    getIt.registerLazySingleton<AuthHandlerInterface>(() => AuthHandlerImp());

    getIt.registerLazySingleton(
      () => AuthSessionManager(getIt<AuthHandlerInterface>()),
    );

    getIt.registerLazySingleton(
      () => DioApiClient(
        getIt<AuthHandlerInterface>(),
        getIt<AuthSessionManager>(),
      ),
    );

    AuthDi.setUp();
    ProfileDi.setUp();
    CampaignDi.setUp();
    ItemDonationDi.setUp();
    MyItemDonationsDi.setUp();
    FinancialDonationDi.setUp();
    NotificationDi.setUp();
  }
}
