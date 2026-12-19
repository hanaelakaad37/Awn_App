import 'package:awn/core/services/snackbar/Snackbar_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../core/theme/text/app_text.dart';
import '../../../../../core/validation/validation.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../../../../../core/widgets/custom_text_input.dart';
import '../../../profile/domain/entities/profile_entity.dart';
import '../../../profile/presentation/manager/profile_bloc.dart';
import '../../../profile/presentation/screens/widget/profile_img_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isInitialized = false;
  ProfileEntity? _profile;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_isInitialized) return;
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is ProfileEntity) {
      _profile = args;
      _fullNameController.text = args.fullName;
      _emailController.text = args.email;
      _mobileNumberController.text = args.phoneNumber;
    }
    _isInitialized = true;
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    final updatedProfile = ProfileEntity(
      id: _profile?.id ?? 0,
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _mobileNumberController.text.trim(),
      imageUrl: _profile?.imageUrl,
      role: _profile?.role ?? '',
      createdAt: _profile?.createdAt ?? DateTime.now(),
    );

    context.read<ProfileBloc>().add(UpdateProfileEvent(updatedProfile));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileImageLoading) {
          EasyLoading.show(status: 'جاري تحديث الصورة...');
        } else if (state is UpdateProfileLoading) {
          EasyLoading.show(status: 'جاري حفظ التعديلات...');
        }

        if (state is ProfileImageSuccess) {
          EasyLoading.dismiss();

          setState(() {
            _profile = state.profile;
          });

          BotToastService.showSuccessMessage('تم تحديث صورة البروفايل بنجاح');
        }

        if (state is ProfileImageError) {
          EasyLoading.dismiss();
          BotToastService.showErrorMessage(state.message);
        }

        if (state is UpdateProfileSuccess) {
          EasyLoading.dismiss();
          BotToastService.showSuccessMessage('تم تعديل البيانات بنجاح');
          Navigator.pop(context, state.profile);
        }

        if (state is UpdateProfileError) {
          EasyLoading.dismiss();
          BotToastService.showErrorMessage(state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.all(4),
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded),
              ),
            ),
          ),
          centerTitle: true,
          title: Text(AppText.editProfile, style: theme.bodyLarge),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Center(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _fullNameController,
                    builder: (context, value, child) {
                      return ProfileImgWidget(
                        imageUrl: _profile?.imageUrl,
                        fullName: value.text.isNotEmpty
                            ? value.text
                            : _profile?.fullName,
                        canEdit: true,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                Form(
                  key: _formKey,
                  child: Column(
                    spacing: 18,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(AppText.fullName, style: theme.titleSmall),
                      CustomTextInput(
                        validator: Validation.validateFullName,
                        hintText: AppText.enterFullName,
                        prefixIcon: const Icon(LucideIcons.user),
                        controller: _fullNameController,
                      ),

                      Text(AppText.email, style: theme.titleSmall),
                      CustomTextInput(
                        validator: Validation.validateEmail,
                        hintText: AppText.enterEmail,
                        prefixIcon: const Icon(LucideIcons.mail),
                        controller: _emailController,
                      ),

                      Text(AppText.phoneNumber, style: theme.titleSmall),
                      CustomTextInput(
                        validator: Validation.validateMobileNumber,
                        hintText: AppText.enterPhoneNumber,
                        prefixIcon: const Icon(LucideIcons.phone),
                        controller: _mobileNumberController,
                      ),

                      const SizedBox(height: 4),

                      CustomButton(
                        onPressed: _saveProfile,
                        text: AppText.saveEdits,
                        btnColor: AppColors.accent,
                        btnTextColor: AppColors.white,
                        radius: 16,
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.064,
                        suffixIcon: const Icon(
                          LucideIcons.bookmark,
                          color: AppColors.white,
                          size: 30,
                        ),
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

  @override
  void dispose() {
    _fullNameController.dispose();
    _mobileNumberController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
