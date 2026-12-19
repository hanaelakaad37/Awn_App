import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/core/widgets/tab_bar.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:awn/modules/Layout/my_donations/presentation/screens/widgets/my_donation_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

import '../../../../../core/widgets/custom_button.dart';
import '../manager/my_item_donation_bloc.dart';

class MyDonationsView extends StatefulWidget {
  final int userId;

  const MyDonationsView({super.key, required this.userId});

  @override
  State<MyDonationsView> createState() => _MyDonationsViewState();
}

class _MyDonationsViewState extends State<MyDonationsView>
    with AutomaticKeepAliveClientMixin {
  int selectedIndex = 0;

  late final ScrollController _scrollController;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final bloc = context.read<MyItemDonationBloc>();

      if (bloc.state is MyItemDonationInitial) {
        bloc.add(GetMyItemDonationEvent(userId: widget.userId));
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<MyItemDonationBloc>().add(
        const LoadMoreMyItemDonationEvent(),
      );
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  List<ItemDonationEntity> _filterDonations(
    List<ItemDonationEntity> donations,
  ) {
    if (selectedIndex == 0) {
      return donations;
    }

    final statusCode = selectedIndex;
    return donations
        .where((donation) => donation.statusCode == statusCode)
        .toList();
  }

  Future<void> _refresh() async {
    context.read<MyItemDonationBloc>().add(
      GetMyItemDonationEvent(userId: widget.userId),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        leading: Navigator.canPop(context)
            ? Padding(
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
              )
            : null,
        centerTitle: true,
        title: Column(
          spacing: 8,
          children: [
            Text(AppText.myDonationsTitle, style: theme.titleSmall),
            Text(
              AppText.myDonationsSubtitle,
              style: theme.bodySmall?.copyWith(color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomTabBar(
              items: AppText.statuses,
              selectedIndex: selectedIndex,
              onItemSelected: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
            ),

            const SizedBox(height: 16),

            Expanded(
              child: BlocBuilder<MyItemDonationBloc, MyItemDonationState>(
                builder: (context, state) {
                  if (state is MyItemDonationLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is MyItemDonationFailure) {
                    return Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 12,
                        children: [
                          Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: theme.bodyMedium,
                          ),

                          CustomButton(
                            onPressed: _refresh,
                            text: AppText.retry,
                            radius: 16,
                            width: 50,
                            height: 50,
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is MyItemDonationSuccess) {
                    final donations = _filterDonations(state.donations);

                    if (donations.isEmpty) {
                      return RefreshIndicator(
                        onRefresh: _refresh,
                        child: ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          children: [
                            Lottie.asset(
                              'assets/animation/thong_bao_awn_colors.json',
                              repeat: false,
                              animate: true,
                              fit: BoxFit.contain,
                            ),
                            Center(
                              child: Text(
                                AppText.noDonationsInStatus,
                                style: theme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: _refresh,
                      child: ListView.separated(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount:
                            donations.length + (state.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == donations.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(child: CircularProgressIndicator()),
                            );
                          }

                          return MyDonationCard(donation: donations[index]);
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(height: 16);
                        },
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
