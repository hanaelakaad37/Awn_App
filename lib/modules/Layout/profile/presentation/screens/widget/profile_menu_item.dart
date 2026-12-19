import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';
class ProfileMenuItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool isLogout;

  const ProfileMenuItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    final itemColor = isLogout
        ? AppColors.error
        : AppColors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 22,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 27,
              color: itemColor,
            ),

            const SizedBox(width: 15),

            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: itemColor,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(),

            Icon(
              Icons.chevron_left,
              size: 27,
              color: itemColor,
            ),
          ],
        ),
      ),
    );
  }
}