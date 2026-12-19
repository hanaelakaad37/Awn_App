
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
class StatisticsItem extends StatelessWidget {
  final String value;
  final String title;

  const StatisticsItem({
    super.key,
    required this.value,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          value,
          style: theme.headlineSmall?.copyWith(
            color: AppColors.accent
          )
        ),

        const SizedBox(height: 8),

        Text(
          title,
          style: theme.bodySmall
        ),
      ],
    );
  }
}