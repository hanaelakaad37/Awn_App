import 'package:awn/core/di/app_di.dart';
import 'package:awn/core/routes/app_routes.dart';
import 'package:awn/core/widgets/custom_button.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../../../../../core/network/api_constants.dart';
import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../../core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/campaign/domain/entities/campaigns_entity.dart';


class CampaignCard extends StatelessWidget {
  final CampaignEntity campaign;

  const CampaignCard({
    super.key,
    required this.campaign,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final progress =
    (campaign.progressPercentage / 100).clamp(0.0, 1.0);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        spacing: 12,
        crossAxisAlignment: CrossAxisAlignment.start,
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
          campaign.imageUrl.isNotEmpty
              ? Image.network(
            '${ApiConstants.baseURL}${campaign.imageUrl}',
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


          Text(
            campaign.title,
            style: theme.titleMedium,
          ),

          Text(
            campaign.description,
            style: theme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),

          Row(
            children: [
              Text(
                AppText.collectedAmount,
                style: theme.titleSmall,
              ),
              Text(
                ' ${campaign.collectedAmount.toStringAsFixed(0)} ${AppText.currency}',
                style: theme.titleSmall?.copyWith(
                  color: AppColors.accent,
                ),
              ),
              const Spacer(),
              Text(
                '${AppText.from} ${campaign.targetAmount.toStringAsFixed(0)} ${AppText.currency}',
                style: theme.titleSmall,
              ),
            ],
          ),

          LinearPercentIndicator(
            percent: progress,
            lineHeight: 9,
            backgroundColor: AppColors.border,
            progressColor: AppColors.accent,
            barRadius: const Radius.circular(20),
            animation: true,
            animationDuration: 800,
            padding: EdgeInsets.zero,
            isRTL: true,
          ),

          CustomButton(
            text: AppText.donateNow,
            btnColor: AppColors.accent,
            btnTextColor: AppColors.white,
            radius: 16,
            width: double.infinity,
            height: MediaQuery.of(context).size.height * 0.055,
            onPressed: () async {
              await Navigator.pushNamed(
                context,
                AppRoutes.payment,
                arguments: {
                  'campaignId': campaign.id,
                  'campaignName': campaign.title,
                },
              );

              getIt<ProfileBloc>().add(GetProfileEvent());
            },
          ),
        ],
      ),
    );
  }
}
