import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:flutter/material.dart';

class PickupFromHomeWidget extends StatelessWidget {
  const PickupFromHomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 75),
      decoration: BoxDecoration(
        color: AppColors.mint.withValues(alpha: 0.5),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          spacing: 8,
          children: [
            const Icon(Icons.inventory_2_outlined),
            Expanded(
              child: Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(AppText.homePickup, style: theme.titleSmall),
                  Text(AppText.pickupDescription, style: theme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
