import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:easy_stepper/easy_stepper.dart';

class DonationStepper extends StatelessWidget {
  final int currentStep;

  const DonationStepper({super.key, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    return EasyStepper(
      activeStep: currentStep,
      stepRadius: 18,
      showLoadingAnimation: false,
      enableStepTapping: false,

      activeStepBackgroundColor: AppColors.accent,
      finishedStepBackgroundColor: AppColors.accent,
      unreachedStepBackgroundColor: AppColors.disabled,

      activeStepTextColor: AppColors.white,
      finishedStepTextColor: AppColors.white,
      unreachedStepTextColor: AppColors.black,
      lineStyle: const LineStyle(
        lineType: LineType.normal,
        lineLength: 70,
        lineThickness: 2,
        unreachedLineColor: AppColors.disabled,
        finishedLineColor: AppColors.accent,
      ),
      steps: const [
        EasyStep(customStep: Text('1')),
        EasyStep(customStep: Text('2')),
        EasyStep(customStep: Text('3')),
      ],
    );
  }
}
