import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors/app_colors.dart';

class CustomTextInput extends StatelessWidget {
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  final TextEditingController controller;
  final String? Function(String?)? validator;

  final int minLines;
  final int maxLines;
  final bool obscureText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextInput({
    super.key,
     this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    required this.controller,
    this.validator,
    this.minLines = 1,
    this.maxLines = 1,
    this.obscureText = false,
    this.keyboardType,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: maxLines > 1
            ? TextInputType.multiline
            : keyboardType ?? TextInputType.text,

        inputFormatters: inputFormatters,
        validator: validator,
        minLines: minLines,
        maxLines: maxLines,

        cursorColor: AppColors.primary,

        decoration: InputDecoration(
          filled: true,
          fillColor: AppColors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.accent),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Colors.red),
          ),
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
          suffixIconColor: AppColors.textSecondary,
          hintText: hintText,
          alignLabelWithHint: true,
          hintStyle: theme.textTheme.bodyLarge?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
