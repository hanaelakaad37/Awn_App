import 'package:awn/core/theme/text/app_text.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';

class CustomDropdownButtonFormField extends StatelessWidget {
  final String? selectedCategory;
  final ValueChanged<String?> onChanged;
  final List<String>? items;
  final Map<String, String>? itemLabels;
  final String? hintText;
  final String? Function(String?)? validator;
  final bool isEnabled;

  const CustomDropdownButtonFormField({
    super.key,
    required this.selectedCategory,
    required this.onChanged,
    this.items,
    this.itemLabels,
    this.hintText,
    this.validator,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> dropdownItems = items ?? AppText.items;
    final theme = Theme.of(context).textTheme;

    return DropdownButtonFormField<String>(
      initialValue: selectedCategory,
      isExpanded: true,
      alignment: AlignmentDirectional.centerStart,

      hint: Text(
        hintText ?? AppText.chooseItem,
        textAlign: TextAlign.right,
        style: theme.bodySmall?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),

      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: isEnabled
            ? AppColors.textSecondary
            : AppColors.textSecondary.withValues(alpha: 0.4),
      ),

      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: AppColors.accent,
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: AppColors.error,
            width: 1.5,
          ),
        ),
      ),

      dropdownColor: AppColors.white,
      borderRadius: BorderRadius.circular(16),

      style: theme.bodySmall?.copyWith(
        color: AppColors.textPrimary,
      ),

      items: dropdownItems.map((itemValue) {
        final label = itemLabels?[itemValue] ?? itemValue;

        return DropdownMenuItem<String>(
          value: itemValue,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            label,
            style: theme.bodySmall?.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
        );
      }).toList(),

      onChanged: isEnabled ? onChanged : null,

      validator: validator,
    );
  }
}
