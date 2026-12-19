import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';

import '../../core/auth_handler/auth_session_manager.dart';
import '../../core/di/app_di.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/snackbar/Snackbar_service.dart';
import '../../core/theme/app_colors/app_colors.dart';
import '../../core/theme/text/app_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    try {
      final authSessionManager = getIt<AuthSessionManager>();

      final isAuthenticated = await authSessionManager.validateSession();

      if (!mounted) return;

      Navigator.pushReplacementNamed(
        context,
        isAuthenticated ? AppRoutes.layout : AppRoutes.login,
      );
    } on DioException {
      if (!mounted) return;

      BotToastService.showErrorMessage('تعذر الاتصال بالخادم، حاولي مرة أخرى');
    } catch (error) {
      if (!mounted) return;

      BotToastService.showErrorMessage('حدث خطأ غير متوقع، حاولي مرة أخرى');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Lottie
            SizedBox(
              height: 200,
              width: 200,
              child: Lottie.asset(
                'assets/animation/splash.json',
                repeat: false,
                animate: true,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 12),

            // App Name
            Text(
                  AppText.appName,
                  textDirection: TextDirection.rtl,
                  style: theme.headlineLarge?.copyWith(
                    fontSize: 60,
                    color: AppColors.white,
                  ),
                )
                .animate()
                .fadeIn(duration: 350.ms)
                .scale(
                  begin: const Offset(0.3, 0.3),
                  end: const Offset(1, 1),
                  duration: 900.ms,
                  curve: Curves.elasticOut,
                ),

            const SizedBox(height: 16),

            Text(
                  AppText.appTitle,
                  textDirection: TextDirection.rtl,
                  style: theme.titleMedium?.copyWith(
                    fontSize: 20,
                    color: AppColors.accent,
                  ),
                )
                .animate()
                .fadeIn(delay: 400.ms, duration: 500.ms)
                .slideY(
                  begin: 1.5,
                  end: 0,
                  delay: 400.ms,
                  duration: 800.ms,
                  curve: Curves.easeOutBack,
                ),
          ],
        ),
      ),
    );
  }
}
