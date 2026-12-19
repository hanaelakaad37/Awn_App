import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/modules/Layout/home/presentation/screens/home_view.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:awn/modules/Layout/profile/presentation/screens/profile_view.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/services/FirebaseMessagingService/firebase_messaging_service.dart';
import '../../core/theme/text/app_text.dart';

import 'campaign/presentation/screens/campaign_screen.dart';
import 'my_donations/presentation/screens/my_donations_view.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {late final List<Widget> _pages = [
  const HomeView(),
  const CampaignScreen(),

  BlocBuilder<ProfileBloc, ProfileState>(
    builder: (context, state) {
      if (state is ProfileSuccess) {
        return MyDonationsView(
          userId: state.profile.id,
        );
      }

      if (state is ProfileLoading || state is ProfileInitial) {
        return const Center(
          child: CircularProgressIndicator(),
        );
      }

      return const Center(
        child: Text('تعذر تحميل بيانات المستخدم'),
      );
    },
  ),

  const ProfileView(),
];

  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // جعل الـ Navigation جاهز لاستقبال الإشعارات
    // بعد أول Frame من LayoutView.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      FcmServices.instance.markNavigationReady();
    });
  }

  @override
  void dispose() {
    // إيقاف التنقل المرتبط بالإشعارات
    FcmServices.instance.markNavigationNotReady();
    // مسح أي إشعار قديم منتظر التنقل
    FcmServices.instance.clearPendingNotification();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.navSelected,
        unselectedItemColor: AppColors.navUnselected,
        showUnselectedLabels: true,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        items: [
          /// Home
          BottomNavigationBarItem(
            activeIcon: Container(
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(LucideIcons.home),
              ),
            ),
            label: AppText.home,
            icon: const Icon(LucideIcons.home),
          ),

          /// Campaigns
          BottomNavigationBarItem(
            activeIcon: Container(
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(LucideIcons.heart),
              ),
            ),
            icon: const Icon(LucideIcons.heart),
            label: AppText.campaigns,
          ),

          /// My Donations
          BottomNavigationBarItem(
            activeIcon: Container(
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(LucideIcons.gift),
              ),
            ),
            icon: const Icon(LucideIcons.gift),
            label: AppText.myDonations,
          ),

          /// Profile
          BottomNavigationBarItem(
            activeIcon: Container(
              decoration: BoxDecoration(
                color: AppColors.mint,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Padding(
                padding: EdgeInsets.all(12.0),
                child: Icon(LucideIcons.userRound),
              ),
            ),
            icon: const Icon(LucideIcons.userRound),
            label: AppText.account,
          ),
        ],
      ),
    );
  }
}
