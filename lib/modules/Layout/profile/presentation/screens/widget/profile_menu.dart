import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:awn/modules/Layout/profile/presentation/screens/widget/profile_menu_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/profile_entity.dart';
import '../edit_profile_screen.dart';
import 'logout_dialog.dart';

class ProfileMenu extends StatelessWidget {
  final ProfileEntity profile;

  const ProfileMenu({super.key, required this.profile, required Null Function() onEditProfile});

  Future<void> _showLogoutDialog(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const LogoutDialog(),
    );

    if (confirmed == true && context.mounted) {
      context.read<ProfileBloc>().add(LogoutEvent());
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        children: [
          ProfileMenuItem(
            title: AppText.personalInfo,
            icon: Icons.person_outline,
            onTap: () {
              final profileBloc = context.read<ProfileBloc>();

              Navigator.push(
                context,
                MaterialPageRoute(
                  settings: RouteSettings(arguments: profile),
                  builder: (context) => BlocProvider.value(
                    value: profileBloc,
                    child: const EditProfileScreen(),
                  ),
                ),
              );
            }
          ),
           Divider(height: 1,),
          ProfileMenuItem(
            title: AppText.logout,
            icon: Icons.logout_rounded,
            isLogout: true,
            onTap: () => _showLogoutDialog(context),
          ),
        ],
      ),
    );
  }
}
