import 'package:awn/core/routes/app_routes.dart';
import 'package:awn/modules/Layout/campaign/presentation/manager/campaigns_bloc.dart';
import 'package:awn/modules/Layout/campaign/presentation/screens/widgets/campaign_card.dart';
import 'package:awn/core/widgets/tab_bar.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CampaignScreen extends StatefulWidget {
  const CampaignScreen({super.key});

  @override
  State<CampaignScreen> createState() => _CampaignScreenState();
}

class _CampaignScreenState extends State<CampaignScreen> {
  int selectedIndex = 0;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    final bloc = context.read<CampaignsBloc>();
    final state = bloc.state;

    if (!state.categoriesLoaded && !state.categoriesLoading) {
      bloc.add(const GetCategoriesEvent());
    }

    if (!state.campaignsLoaded && !state.campaignsLoading) {
      bloc.add(const GetCampaignsEvent());
    } else if (state.campaignsLoaded) {
      final categoryId = state.selectedCategoryId;

      if (categoryId != null) {
        final categoryIndex = state.categories.indexWhere(
          (category) => category.id == categoryId,
        );

        if (categoryIndex != -1) {
          selectedIndex = categoryIndex + 1;
        }
      }
    }
  }

  /// Pagination
  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 200) {
      final state = context.read<CampaignsBloc>().state;

      if (state.campaignsLoaded &&
          !state.campaignsLoading &&
          !state.isLoadingMore &&
          state.hasMore) {
        context.read<CampaignsBloc>().add(const LoadMoreCampaignsEvent());
      }
    }
  }

  void _onCategorySelected(int index) {
    if (selectedIndex == index) return;

    final bloc = context.read<CampaignsBloc>();
    final categories = bloc.state.categories;

    setState(() {
      selectedIndex = index;
    });

    final int? categoryId = index == 0 ? null : categories[index - 1].id;

    bloc.add(GetCampaignsEvent(categoryId: categoryId));

    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: Navigator.canPop(context)
            ? Padding(
                padding: const EdgeInsets.all(4),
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
              )
            : null,
        centerTitle: true,
        title: Column(
          spacing: 8,
          children: [
            Text(AppText.campaignTitle, style: theme.titleSmall),
            Text(
              AppText.campaignDescription,
              style: theme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            const SizedBox(height: 16),

            BlocBuilder<CampaignsBloc, CampaignsState>(
              buildWhen: (previous, current) =>
                  previous.categories != current.categories ||
                  previous.categoriesLoading != current.categoriesLoading ||
                  previous.categoriesError != current.categoriesError,
              builder: (context, state) {
                if (state.categoriesLoading && state.categories.isEmpty) {
                  return Skeletonizer(
                    enabled: true,
                    child: CustomTabBar(
                      items: List.generate(6, (index) => 'Category'),
                      selectedIndex: 0,
                      onItemSelected: (_) {},
                    ),
                  );
                }

                if (state.categoriesError != null && state.categories.isEmpty) {
                  return Column(
                    children: [
                      Text(state.categoriesError!),
                      TextButton(
                        onPressed: () {
                          context.read<CampaignsBloc>().add(
                            const GetCategoriesEvent(),
                          );
                        },
                        child: Text(AppText.retry),
                      ),
                    ],
                  );
                }

                final categoryNames = [
                  AppText.all,
                  ...state.categories.map((category) => category.name),
                ];

                return CustomTabBar(
                  items: categoryNames,
                  selectedIndex: selectedIndex,
                  onItemSelected: _onCategorySelected,
                );
              },
            ),

            const SizedBox(height: 16),

            Expanded(
              child: BlocBuilder<CampaignsBloc, CampaignsState>(
                buildWhen: (previous, current) =>
                    previous.campaigns != current.campaigns ||
                    previous.campaignsLoading != current.campaignsLoading ||
                    previous.campaignsError != current.campaignsError ||
                    previous.isLoadingMore != current.isLoadingMore ||
                    previous.campaignsLoaded != current.campaignsLoaded,
                builder: (context, state) {
                  if (state.campaignsLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  if (state.campaignsError != null) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(state.campaignsError!),
                          TextButton(
                            onPressed: () {
                              final categoryId = selectedIndex == 0
                                  ? null
                                  : context
                                        .read<CampaignsBloc>()
                                        .state
                                        .categories[selectedIndex - 1]
                                        .id;

                              context.read<CampaignsBloc>().add(
                                GetCampaignsEvent(categoryId: categoryId),
                              );
                            },
                            child: Text(
                              AppText.retry,
                              style: theme.titleMedium?.copyWith(
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  if (!state.campaignsLoaded) {
                    return const SizedBox.shrink();
                  }

                  if (state.campaigns.isEmpty) {
                    return Column(
                      children: [
                        Lottie.asset(
                          'assets/animation/thong_bao_awn_colors.json',
                          repeat: false,
                          animate: true,
                          fit: BoxFit.contain,
                        ),
                        Center(
                          child: Text(
                            AppText.noCampaignsCurrently,
                            style: theme.titleMedium,
                          ),
                        ),
                      ],
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(8),
                    itemCount:
                        state.campaigns.length + (state.isLoadingMore ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == state.campaigns.length) {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final campaign = state.campaigns[index];

                      return CampaignCard(campaign: campaign);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
