import 'package:awn/core/routes/app_routes.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'donation_status_ui.dart';

class MyDonationCard extends StatelessWidget {
  final ItemDonationEntity donation;

  const MyDonationCard({super.key, required this.donation});

  String _formatDate(DateTime? date) {
    if (date == null) {
      return AppText.notSpecified;
    }

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();

    return '$day-$month-$year';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final statusUi = DonationStatusUi.fromStatus(donation.statusCode);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 14,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  donation.title,
                  style: theme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 10),

              // Donation Status
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusUi.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5,
                  children: [
                    Icon(statusUi.icon, size: 14, color: statusUi.color),
                    Text(
                      statusUi.title,
                      style: theme.labelSmall?.copyWith(
                        color: statusUi.color,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Category
          Row(
            spacing: 8,
            children: [
              Icon(LucideIcons.layoutGrid, size: 18, color: AppColors.accent),
              Text('${AppText.category} :', style: theme.titleSmall),
              Expanded(
                child: Text(
                  donation.category,
                  style: theme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          // Date and Details Button
          Row(
            children: [
              Icon(
                Icons.calendar_month_rounded,
                size: 18,
                color: AppColors.accent,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _formatDate(donation.createdAt),
                  style: theme.bodySmall,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.myDonationDetails,
                      arguments: donation,
                    );
                  },
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: AppColors.accent,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
