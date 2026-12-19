import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/campaign/presentation/manager/campaigns_bloc.dart';
import 'package:awn/modules/Layout/items_donation/presenation/screens/widgets/custom_dropdown_button_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../items_donation/presenation/screens/widgets/dropdown_skeleton_widget.dart';
import 'donation_option_card.dart';

enum DonationType { general, campaign }

class DonationPurposeWidget extends StatefulWidget {
  final DonationType? initialType;
  final String? initialCampaign;
  final bool disableGeneral;
  final void Function(DonationType? type, String? campaign, String? value)?
  onChanged;

  const DonationPurposeWidget({
    super.key,
    this.onChanged,
    this.initialType,
    this.initialCampaign,
    this.disableGeneral = false,
  });
  @override
  State<DonationPurposeWidget> createState() => _DonationPurposeWidgetState();
}

class _DonationPurposeWidgetState extends State<DonationPurposeWidget> {
  DonationType? selectedType;
  String? selectedCampaign;

  @override
  void initState() {
    super.initState();
    selectedType = widget.initialType;
    selectedCampaign = widget.initialCampaign;
    final campaignsBloc = context.read<CampaignsBloc>();

    if (!campaignsBloc.state.campaignsLoaded &&
        !campaignsBloc.state.campaignsLoading) {
      campaignsBloc.add(const GetCampaignsEvent());
    }
  }

  void _onTypeChanged(DonationType type) {
    setState(() {
      selectedType = type;

      if (type == DonationType.general) {
        selectedCampaign = null;
      }
    });

    _sendData();
  }

  void _onCampaignChanged(String? campaign) {
    setState(() {
      selectedCampaign = campaign;
    });

    _sendData();
  }

  void _sendData() {
    final value = selectedType == DonationType.general
        ? null
        : selectedCampaign;

    widget.onChanged?.call(selectedType, selectedCampaign, value);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              Container(
                width: MediaQuery.sizeOf(context).width * 0.12,
                height: MediaQuery.sizeOf(context).width * 0.12,
                decoration: BoxDecoration(
                  color: AppColors.mint,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    '1',
                    style: theme.titleLarge?.copyWith(color: AppColors.accent),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppText.donationPurposeTitle, style: theme.titleSmall),
                  const SizedBox(height: 8),
                  Text(
                    AppText.donationPurposeSubtitle,
                    style: theme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          Opacity(
            opacity: widget.disableGeneral ? 0.45 : 1,
            child: AbsorbPointer(
              absorbing: widget.disableGeneral,
              child: DonationOptionCard(
                title: AppText.generalDonation,
                subtitle: AppText.generalDonationDescription,
                icon: LucideIcons.heart,
                isSelected: selectedType == DonationType.general,
                onTap: () {
                  _onTypeChanged(DonationType.general);
                },
              ),
            ),
          ),

          const SizedBox(height: 10),

          DonationOptionCard(
            title: AppText.specificCampaign,
            subtitle: AppText.specificCampaignDescription,
            icon: LucideIcons.gift,
            isSelected: selectedType == DonationType.campaign,
            onTap: () {
              _onTypeChanged(DonationType.campaign);
            },
          ),

          if (selectedType == DonationType.campaign) ...[
            const SizedBox(height: 20),

            Text(AppText.chooseCampaign, style: theme.titleSmall),

            const SizedBox(height: 10),

            BlocBuilder<CampaignsBloc, CampaignsState>(
              builder: (context, state) {
                if (state.campaignsLoading && state.campaigns.isEmpty) {
                  return const DropdownSkeletonWidget();
                }

                if (state.campaignsError != null) {
                  return Text(
                    state.campaignsError!,
                    style: theme.bodySmall?.copyWith(color: AppColors.error),
                  );
                }

                final campaignsList = state.campaigns;

                if (campaignsList.isEmpty) {
                  return Text(
                    'لا توجد حملات متاحة حاليًا',
                    style: theme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  );
                }

                final campaignValues = campaignsList
                    .map((campaign) => campaign.id.toString())
                    .toList();

                final campaignLabels = <String, String>{
                  for (final campaign in campaignsList)
                    campaign.id.toString(): campaign.title,
                };

                final safeSelectedCampaign =
                    campaignValues.contains(selectedCampaign)
                    ? selectedCampaign
                    : null;

                return CustomDropdownButtonFormField(
                  selectedCategory: safeSelectedCampaign,
                  items: campaignValues,
                  itemLabels: campaignLabels,
                  hintText: AppText.chooseCampaign,
                  isEnabled: widget.initialCampaign == null,
                  onChanged: _onCampaignChanged,
                );              },
            ),
          ],
        ],
      ),
    );
  }
}
