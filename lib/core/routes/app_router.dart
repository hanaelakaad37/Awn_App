import 'package:awn/modules/Auth/presentation/screens/ForgetPassword/forget_password_screen.dart';
import 'package:awn/modules/Auth/presentation/screens/ForgetPassword/reset_password_screen.dart';
import 'package:awn/modules/Auth/presentation/screens/ForgetPassword/verify_email_screen.dart';
import 'package:awn/modules/Auth/presentation/screens/login.dart';
import 'package:awn/modules/Auth/presentation/screens/signup.dart';
import 'package:awn/modules/Layout/home/presentation/screens/home_view.dart';
import 'package:awn/modules/Layout/layout_view.dart';
import 'package:awn/modules/Layout/my_donations/presentation/screens/my_donation_details.dart';
import 'package:awn/modules/Layout/notification/presentation/screens/notification_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../../modules/Auth/presentation/manager/auth_bloc.dart';
import '../../modules/Layout/campaign/presentation/manager/campaigns_bloc.dart';
import '../../modules/Layout/campaign/presentation/screens/campaign_screen.dart';
import '../../modules/Layout/financial_donation/presentation/manager/financial_donation_bloc.dart';
import '../../modules/Layout/financial_donation/presentation/screens/payment_screen.dart';
import '../../modules/Layout/items_donation/presenation/manager/item_donation_bloc.dart';
import '../../modules/Layout/items_donation/presenation/screens/items_donation_view.dart';
import '../../modules/Layout/my_donations/presentation/manager/my_item_donation_bloc.dart';
import '../../modules/Layout/notification/presentation/manager/notification_bloc.dart';
import '../../modules/Layout/profile/presentation/manager/profile_bloc.dart';
import '../../modules/Layout/profile/presentation/screens/edit_profile_screen.dart';
import '../../modules/splash_screen/splash_screen.dart';
import '../di/app_di.dart';
import 'app_routes.dart';

abstract class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (((context) => const SplashScreen())),
        );
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(),
            child: const LoginScreen(),
          ),
        );
      case AppRoutes.signUp:
        return MaterialPageRoute(
          builder: (((context) => BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(),
            child: const SignupScreen(),
          ))),
        );
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(
          builder: (((context) => BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(),
            child: const ForgetPasswordScreen(),
          ))),
        );

      case AppRoutes.verifyEmail:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(),
            child: const VerifyEmailScreen(),
          ),
          settings: settings,
        );

      case AppRoutes.resetPassword:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<AuthBloc>(
            create: (context) => AuthBloc(),
            child: const ResetPasswordScreen(),
          ),
          settings: settings,
        );
      case AppRoutes.layout:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider<ProfileBloc>.value(
                value: getIt<ProfileBloc>()..add(GetProfileEvent()),
              ),
              BlocProvider<CampaignsBloc>.value(
                value: getIt<CampaignsBloc>()..add(const GetCategoriesEvent()),
              ),
              BlocProvider(create: (context) => getIt<MyItemDonationBloc>()),

              BlocProvider<NotificationBloc>(
                create: (context) => getIt<NotificationBloc>(),
              ),
            ],
            child: const LayoutView(),
          ),
        );
      case AppRoutes.home:
        return MaterialPageRoute(builder: (((context) => const HomeView())));
      case AppRoutes.campaign:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<CampaignsBloc>.value(
            value: getIt<CampaignsBloc>(),
            child: const CampaignScreen(),
          ),
        );
      case AppRoutes.payment:
        final args = settings.arguments as Map<String, dynamic>?;

        final campaignId = args?['campaignId'] as int?;
        final campaignName = args?['campaignName'] as String?;

        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<CampaignsBloc>()),
              BlocProvider(create: (context) => getIt<FinancialDonationBloc>()),
            ],
            child: PaymentScreen(
              campaignId: campaignId,
              campaignName: campaignName,
            ),
          ),
        );
      case AppRoutes.itemDonation:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider.value(value: getIt<CampaignsBloc>()),
              BlocProvider(create: (context) => getIt<ItemDonationBloc>()),
            ],
            child: const ItemsDonationView(),
          ),
        );
      case AppRoutes.editProfile:
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: context.read<ProfileBloc>(),
            child: const EditProfileScreen(),
          ),
          settings: settings,
        );
      case AppRoutes.myDonationDetails:
        return MaterialPageRoute(
          builder: (context) => const MyDonationDetails(),
          settings: settings,
        );
      case AppRoutes.notification:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<NotificationBloc>(
            create: (context) =>
                getIt<NotificationBloc>()..add(const GetNotificationsEvent()),
            child: const NotificationScreen(),
          ),
          settings: settings,
        );
      default:
        return null;
    }
  }
}
