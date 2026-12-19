import 'package:awn/modules/Layout/profile/presentation/screens/widget/profile_img_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../../core/theme/text/app_text.dart';
import '../../../domain/entities/profile_entity.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileEntity profile;
  const ProfileHeader({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final formattedDate = DateFormat('yyyy', 'ar').format(profile.createdAt);

    return Column(
      children: [
        ProfileImgWidget(
          imageUrl: profile.imageUrl,
          fullName: profile.fullName,
        ),
        const SizedBox(height: 15),
        Text(profile.fullName, style: theme.titleLarge),
        const SizedBox(height: 7),
        Text(
          '${AppText.memberSince} $formattedDate',
          style: theme.bodySmall?.copyWith(color: AppColors.textSecondary),
        ),
      ],
    );
  }
}
