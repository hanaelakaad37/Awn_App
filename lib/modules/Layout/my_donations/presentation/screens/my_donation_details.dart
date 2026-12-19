import 'package:awn/core/config/gen/assets.gen.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/network/api_constants.dart';
import 'widgets/donation_status_ui.dart';

class MyDonationDetails extends StatelessWidget {
  const MyDonationDetails({super.key});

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

    final donation = ModalRoute.of(context)!.settings.arguments as ItemDonationEntity;
    final statusUi = DonationStatusUi.fromStatus(donation.statusCode);

    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
          ),
        ),
        centerTitle: true,
        title: Column(
          spacing: 8,
          children: [
            Text(AppText.donationDetailsTitle, style: theme.titleSmall),
            Text(
              AppText.donationDetailsSubtitle,
              style: theme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children: [
              Container(
                width: double.infinity,
                height: MediaQuery.sizeOf(context).height * 0.3,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.border),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child:
                      donation.imageUrl != null && donation.imageUrl!.isNotEmpty
                      ? Image.network(
                          '${ApiConstants.baseURL}${donation.imageUrl}',
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Image Error: $error');

                            return const Center(
                              child: Icon(
                                LucideIcons.image,
                                size: 60,
                                color: AppColors.textSecondary,
                              ),
                            );
                          },
                        )
                      : const Center(
                          child: Icon(
                            LucideIcons.image,
                            size: 60,
                            color: AppColors.textSecondary,
                          ),
                        ),
                ),
              ),
              // Item Name
              Text(donation.title, style: theme.titleMedium),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 18,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Icon(
                          LucideIcons.layoutGrid,
                          size: 24,
                          color: AppColors.accent,
                        ),
                        Text('${AppText.category}:', style: theme.titleSmall),
                        Expanded(
                          child: Text(
                            donation.category,
                            style: theme.bodyLarge?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Icon(
                          Icons.campaign_outlined,
                          size: 24,
                          color: AppColors.accent,
                        ),
                        Text('${AppText.campaign}:', style: theme.titleSmall),
                        Expanded(
                          child: Text(
                            donation.campaignTitle ?? 'تبرع عام',
                            style: theme.bodyLarge?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Divider(color: AppColors.border),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 10,
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            Icon(
                              Icons.description_outlined,
                              size: 24,
                              color: AppColors.accent,
                            ),
                            Text(
                              AppText.itemDescriptionAndCondition,
                              style: theme.titleSmall,
                            ),
                          ],
                        ),
                        Text(
                          donation.description,
                          style: theme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.calendar_month_outlined,
                    size: 24,
                    color: AppColors.accent,
                  ),
                  Text('${AppText.addDate}:', style: theme.titleSmall),
                  Expanded(
                    child: Text(
                      _formatDate(donation.createdAt),
                      style: theme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: statusUi.color.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: statusUi.color.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Row(
                      spacing: 10,
                      children: [
                        Icon(statusUi.icon, size: 26, color: statusUi.color),
                        Text(
                          statusUi.title,
                          style: theme.titleMedium?.copyWith(
                            color: statusUi.color,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      statusUi.message,
                      style: theme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
