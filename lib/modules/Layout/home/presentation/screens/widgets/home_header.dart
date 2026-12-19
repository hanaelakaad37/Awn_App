import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../../core/routes/app_routes.dart';
import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../../core/theme/text/app_text.dart';
import '../../../../notification/presentation/manager/notification_bloc.dart';
import '../../../../profile/domain/entities/profile_entity.dart';
import '../../../../profile/presentation/manager/profile_bloc.dart';
import '../../../../profile/presentation/screens/widget/profile_img_widget.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  ProfileEntity? _getProfile(ProfileState state) {
    if (state is ProfileSuccess) {
      return state.profile;
    }

    if (state is UpdateProfileSuccess) {
      return state.profile;
    }

    if (state is UpdateProfileLoading) {
      return state.profile;
    }

    if (state is UpdateProfileError) {
      return state.profile;
    }

    if (state is ProfileImageLoading) {
      return state.profile;
    }

    if (state is ProfileImageSuccess) {
      return state.profile;
    }

    if (state is ProfileImageError) {
      return state.profile;
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        final profile = _getProfile(state);

        return Row(
          spacing: 12,
          children: [
            // Profile Image
            if (state is ProfileLoading && profile == null)
              const CircleAvatar(
                radius: 25,
                backgroundColor: AppColors.mint,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              ProfileImgWidget(
                imageUrl: profile?.imageUrl,
                fullName: profile?.fullName,
                size: 60,
              ),

            // Greeting and Name
            Expanded(
              child: Column(
                spacing: 4,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppText.hello,
                    style: theme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),

                  if (state is ProfileLoading)
                    Skeletonizer(
                      enabled: true,
                      child: Text(
                        'Loading User Name',
                        style: theme.titleMedium,
                      ),
                    )
                  else if (state is ProfileError)
                    Text(AppText.failedToLoadName, style: theme.titleMedium)
                  else if (profile != null)
                    Text(
                      profile.fullName,
                      style: theme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    )
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),

            // Notification
            BlocBuilder<NotificationBloc, NotificationState>(
              builder: (context, state) {
                int unreadCount = 0;

                if (state is NotificationSuccess) {
                  unreadCount = state.unreadCount;
                } else if (state is NotificationUnreadCountSuccess) {
                  unreadCount = state.unreadCount;
                }

                return GestureDetector(
                  onTap: () async {
                    await Navigator.pushNamed(context, AppRoutes.notification);

                    if (context.mounted) {
                      context.read<NotificationBloc>().add(
                        const GetUnreadCountEvent(),
                      );
                    }
                  },
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Padding(
                        padding: EdgeInsets.all(8),
                        child: Icon(LucideIcons.bell),
                      ),

                      if (unreadCount > 0)
                        Positioned(
                          right: 5,
                          top: 4,
                          child: Container(
                            width: 9,
                            height: 9,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
