
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget {
  final List<String> items;
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  const CustomTabBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(
          items.length,
              (index) {
            final isSelected = selectedIndex == index;

            return GestureDetector(
              onTap: () => onItemSelected(index),
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 2,
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: Text(
                  items[index],
                  style: TextStyle(
                    color: isSelected
                        ? AppColors.white
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
