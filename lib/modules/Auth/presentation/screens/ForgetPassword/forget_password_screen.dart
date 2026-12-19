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
import '../../../../../core/widgets/custom_text_input.dart';
import '../../../domain/entities/forget_password_entity.dart';
import '../../manager/auth_bloc.dart';
import '../widgets/forget_password_stepper.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            EasyLoading.show();
          }

          if (state is AuthSuccess) {
            EasyLoading.dismiss();

            BotToastService.showSuccessMessage(
              AppText.verifyEmailDescription,
            );
            debugPrint(
              'Email before navigation: ${_emailController.text.trim()}',
            );
            Navigator.pushNamed(
              context,
              AppRoutes.verifyEmail,
              arguments: _emailController.text.trim(),
            );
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
            child: Icon(Icons.favorite_border_rounded, color: AppColors.white),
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
                onTap:()=> Navigator.pop(context),
                child: Icon(Icons.arrow_forward,color: AppColors.white,size: 30,)),
          )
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
              ForgetPasswordStepper(currentStep: 0),
              Container(
                width: MediaQuery.of(context).size.width * 0.25,
                height: MediaQuery.of(context).size.width * 0.25,
                decoration: BoxDecoration(),
                child: Assets.images.forgotPassword.image(color: AppColors.mint),
              ),
          
              Text(
                AppText.forgetPasswordTitle,
                style: theme.headlineMedium?.copyWith(color: AppColors.white),
              ),
              Text(
                AppText.forgetPasswordDescription,
                style: theme.titleSmall?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              Form(
                key: _formKey,
                child: Column(
                  spacing: 18,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppText.email,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: Validation.validateEmail,
                      hintText: AppText.enterEmail,
                      controller: _emailController,
                    ),
          
                    CustomButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final data = ForgetPasswordEntity(
                              email: _emailController.text.trim(),
                            );

                            context.read<AuthBloc>().add(
                              ForgetPasswordEvent(data: data),
                            );
                          }
                        },
                      text: AppText.sendVerificationCode,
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
    ));
  }
}
