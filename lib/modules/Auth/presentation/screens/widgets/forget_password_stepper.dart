import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors/app_colors.dart';
class ForgetPasswordStepper extends StatelessWidget {
  final int currentStep;

  const ForgetPasswordStepper({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(3, (index) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 5,
            decoration: BoxDecoration(
              color: index <= currentStep
                  ? AppColors.accent
                  : AppColors.disabled,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }),
    );
  }
}