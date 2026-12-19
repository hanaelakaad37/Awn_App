import 'package:flutter/material.dart';
import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../../core/theme/text/app_text.dart';

class DonationStatusUi {
  final String title;
  final String message;
  final Color color;
  final IconData icon;

  const DonationStatusUi({
    required this.title,
    required this.message,
    required this.color,
    required this.icon,
  });

  factory DonationStatusUi.fromStatus(int statusCode) {
    switch (statusCode) {
      case 1:
        return DonationStatusUi(
          title: AppText.statuses[1],
          message: AppText.statusMessages[0],
          color: AppColors.warning,
          icon: Icons.access_time_rounded,
        );

      case 2:
        return DonationStatusUi(
          title: AppText.statuses[2],
          message: AppText.statusMessages[1],
          color: AppColors.success,
          icon: Icons.check_circle_outline,
        );

      case 3:
        return DonationStatusUi(
          title: AppText.statuses[3],
          message: AppText.statusMessages[2],
          color: AppColors.error,
          icon: Icons.cancel_outlined,
        );

      default:
        return DonationStatusUi(
          title: AppText.unknownStatus,
          message: AppText.unknownStatusMessage,
          color: AppColors.textSecondary,
          icon: Icons.info_outline,
        );
    }
  }
}