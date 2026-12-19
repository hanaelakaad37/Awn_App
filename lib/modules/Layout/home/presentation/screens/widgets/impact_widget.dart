import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImpactWidget extends StatelessWidget {
  const ImpactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                spacing: 8,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppText.monthlyImpact,
                    style: theme.bodySmall?.copyWith(color: AppColors.disabled),
                  ),
                  BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      final count =
                          state is ProfileSuccess &&
                              state.donationSummary != null
                          ? state.donationSummary!.monthlyFamiliesReached
                                .toString()
                          : '--';

                      return Row(
                        spacing: 8,
                        children: [
                          Text(
                            count,
                            style: theme.titleLarge?.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                          Text(
                            AppText.familiesHelped,
                            style: theme.titleLarge?.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  Text(
                    AppText.yourGivingReached,
                    style: theme.bodySmall?.copyWith(color: AppColors.disabled),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              width: MediaQuery.of(context).size.width * 0.25,
              height: MediaQuery.of(context).size.height * 0.1,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.circles.withValues(alpha: 0.55),
                border: Border.all(color: AppColors.circles, width: 1),
              ),
              child: Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.3,
                  height: MediaQuery.of(context).size.width * 0.16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accent.withValues(alpha: 0.15),
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: AppColors.accent,
                    size: 40,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
