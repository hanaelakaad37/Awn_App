import 'package:awn/core/di/app_di.dart';
import 'package:awn/core/routes/app_routes.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/campaign/presentation/manager/campaigns_bloc.dart';
import 'package:awn/modules/Layout/campaign/presentation/screens/widgets/campaign_card.dart';
import 'package:awn/modules/Layout/home/presentation/screens/widgets/home_header.dart';
import 'package:awn/modules/Layout/home/presentation/screens/widgets/impact_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../notification/presentation/manager/notification_bloc.dart';
import '../../../profile/presentation/manager/profile_bloc.dart';
import 'widgets/donation_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<CampaignsBloc>();
    final state = bloc.state;
    if (!state.homeCampaignsLoaded && !state.homeLoading) {
      bloc.add(const GetHomeCampaignsEvent());
    }
    context.read<NotificationBloc>().add(const GetUnreadCountEvent());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeHeader(),
                const SizedBox(height: 20),
                ImpactWidget(),
                const SizedBox(height: 16),
                Text(
                  AppText.startGiving,
                  style: theme.bodyLarge?.copyWith(color: AppColors.accent),
                ),
                Text(AppText.howToHelp, style: theme.titleLarge),

                const SizedBox(height: 16),

                Row(
                  children: [
                    DonationCard(
                      title: AppText.financialDonation,
                      subtitle: AppText.financialDonationSubtitle,
                      icon: Icons.payments_outlined,
                      backgroundColor: AppColors.primary,
                      iconColor: AppColors.accent,
                      iconBackgroundColor: AppColors.accent.withValues(
                        alpha: 0.12,
                      ),
                      textColor: AppColors.white,
                      onTap: () async {
                        await Navigator.pushNamed(
                          context,
                          AppRoutes.payment,
                        );

                        getIt<ProfileBloc>().add(GetProfileEvent());
                      },
                    ),

                    const Spacer(),

                    DonationCard(
                      title: AppText.itemsDonation,
                      subtitle: AppText.itemsDonationSubtitle,
                      icon: Icons.inventory_2_outlined,
                      backgroundColor: AppColors.mint,
                      iconColor: AppColors.success,
                      iconBackgroundColor: AppColors.white,
                      textColor: AppColors.textPrimary,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.itemDonation);
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Text(
                  AppText.makeDifference,
                  style: theme.bodyLarge?.copyWith(color: AppColors.accent),
                ),

                Row(
                  children: [
                    Text(AppText.casesNeedSupport, style: theme.titleLarge),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.campaign);
                      },
                      child: Row(
                        spacing: 8,
                        children: [
                          Text(
                            AppText.viewAll,
                            style: theme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 20,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                BlocBuilder<CampaignsBloc, CampaignsState>(
                  buildWhen: (previous, current) =>
                      previous.homeCampaigns != current.homeCampaigns ||
                      previous.homeLoading != current.homeLoading ||
                      previous.homeError != current.homeError,
                  builder: (context, state) {
                    if (state.homeLoading) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        ),
                      );
                    }

                    if (state.homeError != null) {
                      return Center(
                        child: Column(
                          children: [
                            Text(state.homeError!),
                            TextButton(
                              onPressed: () {
                                context.read<CampaignsBloc>().add(
                                  const GetHomeCampaignsEvent(),
                                );
                              },
                              child: Text(
                                AppText.retry,
                                style: theme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    if (state.homeCampaigns.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            AppText.noCampaignsCurrently,
                            style: theme.bodyLarge,
                          ),
                        ),
                      );
                    }
                    return Column(
                      children: state.homeCampaigns.map((campaign) {
                        return CampaignCard(campaign: campaign);
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
