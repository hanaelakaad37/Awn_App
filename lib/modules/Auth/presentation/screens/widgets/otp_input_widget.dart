
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

class OtpInputWidget extends StatelessWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final void Function(String)? onCompleted;
  final void Function(String)? onChanged;
  final int length;

  const OtpInputWidget({
    super.key,
    required this.controller,
    this.validator,
    this.onCompleted,
    this.onChanged,
    this.length = 6,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    final defaultPinTheme = PinTheme(
      width: MediaQuery.of(context).size.width * 0.13,
      height: MediaQuery.of(context).size.height * 0.06,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      textStyle: theme.titleLarge,
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          color: AppColors.disabled,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color:AppColors.white,
        border: Border.all(
          color: AppColors.accent,
          width: 3,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          color:AppColors.accent,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(
          color:AppColors.error,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
    );

    return Material(
      color: Colors.transparent,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Pinput(
          length: length,
          controller: controller,
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: focusedPinTheme,
          submittedPinTheme: submittedPinTheme,
          errorPinTheme: errorPinTheme,
          keyboardType: TextInputType.number,
          validator: validator,
          onCompleted: onCompleted,
          separatorBuilder: (index) => const SizedBox(width: 8),
        ),
      ),
    );
  }
}
