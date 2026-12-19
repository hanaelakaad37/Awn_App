import 'package:awn/core/routes/app_routes.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/core/widgets/custom_button.dart';
import 'package:awn/core/widgets/custom_text_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/services/snackbar/Snackbar_service.dart';
import '../../../../core/validation/validation.dart';
import '../../domain/entities/login_entity.dart';
import '../manager/auth_bloc.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController =TextEditingController();
  final TextEditingController _passwordController =TextEditingController();
  final _formKey=GlobalKey<FormState>();
  bool _isPasswordObscured = true;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;
    return  BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthLoading) {
            EasyLoading.show();
          }

          if (state is AuthSuccess) {
            EasyLoading.dismiss();
            Navigator.pushNamedAndRemoveUntil(
                context, AppRoutes.layout, (route) => false);
          }

          if (state is AuthError) {
            /// BotToast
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
              child: Icon(Icons.favorite_border_rounded ,color: AppColors.white,)),
        ),
        title: Column(
          spacing: 4,
          children: [
            Text(AppText.appName ,style: theme.headlineSmall?.copyWith(color: AppColors.white),),
            Text(AppText.appNameEn,style: theme.titleMedium?.copyWith(color: AppColors.accent),)
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all( 16),
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16,),
             Text(AppText.welcomeBack,style: theme.titleMedium?.copyWith(color: AppColors.accent)),
              Text(AppText.loginTitle,style: theme.headlineMedium?.copyWith(color: AppColors.white),),
              Text(AppText.loginSubtitle,style: theme.titleSmall?.copyWith(color: AppColors.textSecondary)),
              const  SizedBox(height: 16,),
              Form(
                key: _formKey,
                  child: Column(
                    spacing: 18,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(AppText.email,style: theme.titleSmall?.copyWith(color: AppColors.white)),
                   CustomTextInput(
                       validator: Validation.validateEmail,
                       prefixIcon: Icon(LucideIcons.mail),
                       hintText: AppText.enterEmail,
                       controller:_emailController ),

                      Text(AppText.password,style: theme.titleSmall?.copyWith(color: AppColors.white)),
                      CustomTextInput(
                        validator: Validation.validatePassword,
                        hintText: AppText.enterPassword,
                        prefixIcon: const Icon(LucideIcons.lock),
                        controller: _passwordController,
                        obscureText: _isPasswordObscured,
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
                      GestureDetector(
                        onTap: ()=>Navigator.pushNamed(context, AppRoutes.forgetPassword),
                          child: Text(AppText.forgotPassword,style: theme.titleSmall?.copyWith(color: AppColors.accent))),

                      CustomButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final data = LoginEntity(
                              email: _emailController.text.trim(),
                              password: _passwordController.text,
                            );

                            context.read<AuthBloc>().add(
                              LogInEvent(data: data),
                            );
                          }
                        },                          text: AppText.login,
                        btnColor: AppColors.accent,
                        btnTextColor: AppColors.white,
                          radius: 16,
                          width: double.infinity,
                          height: MediaQuery.of(context).size.height * 0.064,
                        suffixIcon: Icon(Icons.arrow_back_ios_new ,color: AppColors.white,),
                      )

                ],
              )),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 8,
                children: [
                 Text(AppText.noAccount,style: theme.bodyLarge?.copyWith(color: AppColors.textSecondary)),
                  GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(context, AppRoutes.signUp),
                      child: Text(AppText.signUp,style: theme.titleSmall?.copyWith(color: AppColors.white)))
                ],
              )

            ],
          ),
        ),
      ),
    ));
  }
}
