import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../theme/app_colors/app_colors.dart';


void configureEasyLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.circle
    ..maskType = EasyLoadingMaskType.none
    ..toastPosition = EasyLoadingToastPosition.center
    ..animationStyle = EasyLoadingAnimationStyle.opacity
    ..indicatorSize = 44
    ..radius = 6
    ..progressColor =  AppColors.primary
    ..backgroundColor = AppColors.primary
    ..indicatorColor = AppColors.primary
    ..textColor = AppColors.white
    ..maskColor = AppColors.primary

    ..userInteractions = true
    ..dismissOnTap = false;

}