import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import '../../../../../core/config/gen/assets.gen.dart';
import '../../../../../core/routes/app_routes.dart';
import '../../../../../core/services/snackbar/Snackbar_service.dart';
import '../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../core/theme/text/app_text.dart';
import '../../../../../core/validation/validation.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../domain/entities/forget_password_entity.dart';
import '../../manager/auth_bloc.dart';
import '../widgets/forget_password_stepper.dart';
import '../widgets/otp_input_widget.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final _formKey = GlobalKey<FormState>();
  final otpController = TextEditingController();
  int remainingSeconds = 120;
  Timer? timer;
  bool isCounting = false;
  @override
  void initState() {
    super.initState();
  }

  void startTimer() {
    timer?.cancel();

    setState(() {
      isCounting = true;
      remainingSeconds = 120;
    });

    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();

        setState(() {
          isCounting = false;
        });
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final args = ModalRoute.of(context)?.settings.arguments;
    final email = args as String;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthLoading) {
          EasyLoading.show();
        }

        if (state is AuthSuccess) {
          EasyLoading.dismiss();

          BotToastService.showSuccessMessage('تم إعادة إرسال رمز التحقق بنجاح');

          otpController.clear();

          setState(() {
            remainingSeconds = 120;
            isCounting = true;
          });

          startTimer();
        }

        if (state is AuthError) {
          EasyLoading.dismiss();
          BotToastService.showErrorMessage(state.errorMessage);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(4.0),
            child: CircleAvatar(
              backgroundColor: AppColors.accent,
              child: Icon(
                Icons.favorite_border_rounded,
                color: AppColors.white,
              ),
            ),
          ),
          title: Column(
            spacing: 4,
            children: [
              Text(
                AppText.appName,
                style: theme.headlineSmall?.copyWith(color: AppColors.white),
              ),
              Text(
                AppText.appNameEn,
                style: theme.titleMedium?.copyWith(color: AppColors.accent),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Icon(
                  Icons.arrow_forward,
                  color: AppColors.white,
                  size: 30,
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              spacing: 24,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8),
                ForgetPasswordStepper(currentStep: 1),
                Container(
                  width: MediaQuery.of(context).size.width * 0.25,
                  height: MediaQuery.of(context).size.width * 0.25,
                  decoration: BoxDecoration(),
                  child: Assets.images.verification.image(
                    color: AppColors.mint,
                  ),
                ),

                Text(
                  AppText.verifyEmailTitle,
                  style: theme.headlineMedium?.copyWith(color: AppColors.white),
                ),
                Text(
                  AppText.verifyEmailDescription,
                  style: theme.titleSmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 16),
                Form(
                  key: _formKey,
                  child: Column(
                    spacing: 18,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OtpInputWidget(
                        controller: otpController,
                        validator: Validation.validateOtp,
                        onCompleted: (pin) {
                          debugPrint(pin);
                        },
                      ),

                      Row(
                        children: [
                          if (!isCounting)
                            Text(
                              AppText.codeNotReach,
                              style: theme.bodyLarge?.copyWith(
                                color: AppColors.white,
                              ),
                            ),

                          const Spacer(),

                          GestureDetector(
                            onTap: () {
                              if (!isCounting) {
                                context.read<AuthBloc>().add(
                                  ForgetPasswordEvent(
                                    data: ForgetPasswordEntity(email: email),
                                  ),
                                );
                              }
                            },
                            child: Text(
                              isCounting
                                  ? '${AppText.resendCodeIn} $remainingSeconds ${AppText.minute}'
                                  : AppText.resendCode,
                              style: theme.titleSmall?.copyWith(
                                color: isCounting
                                    ? AppColors.white
                                    : AppColors.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                      CustomButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.resetPassword,
                              arguments: {
                                'email': email,
                                'code': otpController.text.trim(),
                              },
                            );
                          }
                        },
                        text: AppText.verifyCode,
                        btnColor: AppColors.accent,
                        btnTextColor: AppColors.white,
                        radius: 16,
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.064,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
