import 'package:awn/core/routes/app_routes.dart';
import 'package:awn/modules/Layout/profile/domain/entities/profile_entity.dart';
import 'package:awn/modules/Layout/profile/presentation/screens/widget/profile_header.dart';
import 'package:awn/modules/Layout/profile/presentation/screens/widget/profile_menu.dart';
import 'package:awn/modules/Layout/profile/presentation/screens/widget/profile_statistics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../../../core/services/snackbar/Snackbar_service.dart';
import '../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../core/theme/text/app_text.dart';
import '../manager/profile_bloc.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  ProfileEntity? _cachedProfile;
  Future<void> _openEditProfile(
    BuildContext context,
    ProfileEntity profile,
  ) async {
    final updatedProfile = await Navigator.pushNamed(
      context,
      AppRoutes.editProfile,
      arguments: profile,
    );

    if (updatedProfile is ProfileEntity && mounted) {
      setState(() {
        _cachedProfile = updatedProfile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 4,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: AppColors.accent,
                child: Icon(
                  Icons.favorite_border_rounded,
                  color: AppColors.white,
                ),
              ),
            ),
            Column(
              spacing: 4,
              children: [
                Text(
                  AppText.appName,
                  style: theme.headlineSmall?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  AppText.appNameEn,
                  style: theme.titleMedium?.copyWith(color: AppColors.accent),
                ),
              ],
            ),
          ],
        ),
      ),
      body: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is LogoutLoading) {
            EasyLoading.show();
          }

          if (state is LogoutSuccess) {
            EasyLoading.dismiss();
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
              (route) => false,
            );
          }

          if (state is LogoutError) {
            EasyLoading.dismiss();
            BotToastService.showErrorMessage(state.message);
          }
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileSuccess) {
              _cachedProfile = state.profile;
            } else if (state is UpdateProfileSuccess) {
              _cachedProfile = state.profile;
            } else if (state is UpdateProfileLoading) {
              _cachedProfile = state.profile;
            } else if (state is UpdateProfileError) {
              _cachedProfile = state.profile;
            } else if (state is ProfileImageSuccess) {
              _cachedProfile = state.profile;
            }

            if (state is ProfileLoading && _cachedProfile == null) {
              return Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            if (state is ProfileError && _cachedProfile == null) {
              return Center(child: Text(state.errorMessage));
            }

            if (_cachedProfile != null) {
              final profile = _cachedProfile!;
              final summary = state is ProfileSuccess
                  ? state.donationSummary
                  : null;
              final isSummaryLoading = state is ProfileSuccess
                  ? state.isSummaryLoading
                  : false;

              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    spacing: 16,
                    children: [
                      ProfileHeader(profile: profile),
                      const SizedBox(height: 16),
                      ProfileStatistics(
                        donationSummary: summary,
                        isLoading: isSummaryLoading,
                      ),
                      ProfileMenu(
                        profile: profile,
                        onEditProfile: () {
                          _openEditProfile(context, profile);
                        },
                      ),
                    ],
                  ),
                ),
              );
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
