import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/routes/app_routes.dart';
import '../../../../core/services/snackbar/Snackbar_service.dart';
import '../../../../core/theme/app_colors/app_colors.dart';
import '../../../../core/theme/text/app_text.dart';
import '../../../../core/validation/validation.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_input.dart';
import '../../domain/entities/signup_entity.dart';
import '../manager/auth_bloc.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return BlocListener<AuthBloc,AuthState>(
        listener:(context,state){
          if (state is AuthLoading) {
            EasyLoading.show();
          }

          if (state is AuthSuccess) {
            EasyLoading.dismiss();
            BotToastService.showSuccessMessage(AppText.createAccountSuccessfully);
            Navigator.pushNamedAndRemoveUntil(
                context, AppRoutes.login, (route) => false);

          }
          if (state is AuthError) {
            /// BotToast
            EasyLoading.dismiss();
            BotToastService.showErrorMessage(state.errorMessage);
          }
        }, child: Scaffold(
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
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 8),
              Text(
                AppText.startGivingJourney,
                style: theme.titleMedium?.copyWith(color: AppColors.accent),
              ),
              Text(
                AppText.createAccountTitle,
                style: theme.headlineMedium?.copyWith(color: AppColors.white),
              ),
              Text(
                AppText.createAccountSubtitle,
                style: theme.titleSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Form(
                key: _formKey,
                child: Column(
                  spacing: 18,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppText.fullName,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: Validation.validateFullName,
                      prefixIcon: Icon(LucideIcons.user),

                      hintText: AppText.enterFullName,
                      controller: _fullNameController,
                    ),

                    Text(
                      AppText.email,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: Validation.validateEmail,
                      hintText: AppText.enterEmail,
                      prefixIcon: Icon(LucideIcons.mail),

                      controller: _emailController,
                    ),

                    Text(
                      AppText.phoneNumber,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: Validation.validateMobileNumber,
                      hintText: AppText.enterPhoneNumber,
                      prefixIcon: Icon(LucideIcons.phone),
                      controller: _mobileNumberController,
                    ),

                    Text(
                      AppText.password,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: Validation.validatePassword,
                      prefixIcon: const Icon(LucideIcons.lock),
                      obscureText: _isPasswordObscured,
                      hintText: AppText.enterPassword,
                      controller: _passwordController,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordObscured
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: AppColors.textSecondary,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordObscured = !_isPasswordObscured;
                          });
                        },
                      ),
                    ),

                    Text(
                      AppText.confirmPassword,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: (value) {
                        return Validation.validateConfirmPassword(
                          value,
                          password: _passwordController.text,
                        );
                      },
                      prefixIcon: const Icon(LucideIcons.lock),
                      obscureText: _isConfirmPasswordObscured,
                      hintText: AppText.enterConfirmPassword,
                      controller: _confirmPasswordController,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordObscured
                              ? Icons.visibility_off_rounded
                              : Icons.visibility_rounded,
                          color: AppColors.textSecondary,
                        ),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordObscured =
                                !_isConfirmPasswordObscured;
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 4),

                    CustomButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final data = SignUpEntity(
                            fullName: _fullNameController.text,
                            email: _emailController.text,
                            password: _passwordController.text,
                            confirmPassword: _confirmPasswordController.text,
                            phoneNumber: _mobileNumberController.text,
                          );
                          context.read<AuthBloc>().add(SignUpEvent(data: data));
                        }
                      },
                      text: AppText.createAccount,
                      btnColor: AppColors.accent,
                      btnTextColor: AppColors.white,
                      radius: 16,
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.064,
                      suffixIcon: Icon(
                        Icons.arrow_back_ios_new,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                  Text(
                    AppText.alreadyHaveAccount,
                    style: theme.bodyLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.login,
                    ),
                    child: Text(
                      AppText.login,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
