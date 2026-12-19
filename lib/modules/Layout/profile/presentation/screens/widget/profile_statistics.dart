import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/profile/domain/entities/donation_summary_entity.dart';
import 'package:awn/modules/Layout/profile/presentation/screens/widget/statistics_item.dart';
import 'package:flutter/material.dart';

class ProfileStatistics extends StatelessWidget {
  final DonationSummaryEntity? donationSummary;
  final bool isLoading;
  final String? error;

  const ProfileStatistics({
    super.key,
    this.donationSummary,
    this.isLoading = false,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    final donationsCount = donationSummary?.donationsCount.toString() ?? '--';

    final contributions = donationSummary == null
        ? '--'
        : '${donationSummary!.totalContributions.toStringAsFixed(0)} ';

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: StatisticsItem(
              value: isLoading ? '...' : donationsCount,
              title: AppText.donations,
            ),
          ),
          Expanded(
            child: StatisticsItem(
              value: isLoading ? '...' : contributions,
              title: AppText.contributions,
            ),
          ),
        ],
      ),
    );
  }
}
