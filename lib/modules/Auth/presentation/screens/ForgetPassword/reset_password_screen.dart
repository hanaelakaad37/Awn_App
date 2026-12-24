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
import '../../../domain/entities/reset_password_entity.dart';
import '../../manager/auth_bloc.dart';
import '../widgets/forget_password_stepper.dart';
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController =TextEditingController();
  final TextEditingController _confirmPasswordController =TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isPasswordObscured = true;
  bool _isConfirmPasswordObscured = true;


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final email = args['email'] as String;
    final code = args['code'] as String;
    return BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            EasyLoading.show();
          }

          if (state is AuthSuccess) {
            EasyLoading.dismiss();

            BotToastService.showSuccessMessage(
              'تم تغيير كلمة المرور بنجاح',
            );

            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
                  (route) => false,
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
              ForgetPasswordStepper(currentStep: 2),
              Container(
                width: MediaQuery.of(context).size.width * 0.25,
                height: MediaQuery.of(context).size.width * 0.25,
                decoration: BoxDecoration(),
                child: Assets.images.resetPassword.image(color: AppColors.mint),
              ),

              Text(
                AppText.resetPasswordTitle,
                style: theme.headlineMedium?.copyWith(color: AppColors.white),
              ),
              Text(
                AppText.resetPasswordDescription,
                style: theme.titleSmall?.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 8),
              Form(
                key: _formKey,
                child: Column(
                  spacing: 18,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppText.newPassword,
                      style: theme.titleSmall?.copyWith(color: AppColors.white),
                    ),
                    CustomTextInput(
                      validator: Validation.validatePassword,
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
                    CustomButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final data = ResetPasswordEntity(
                            email: email,
                            code: code,
                            newPassword: _passwordController.text,
                          );

                          context.read<AuthBloc>().add(
                            ResetPasswordEvent(data: data),
                          );
                        }
                      },
                      text: AppText.saveNewPassword,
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
