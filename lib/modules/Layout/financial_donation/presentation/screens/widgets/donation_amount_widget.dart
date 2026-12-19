import 'package:awn/core/validation/validation.dart';
import 'package:awn/core/widgets/custom_text_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../../core/theme/text/app_text.dart';

class DonationAmountWidget extends StatelessWidget {
  final TextEditingController controller;

  const DonationAmountWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final theme = Theme.of(context).textTheme;


    return Container(
      padding: EdgeInsets.all(width * 0.035),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.border,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            children: [

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          width: MediaQuery.sizeOf(context).width * 0.12,
                          height: MediaQuery.sizeOf(context).width * 0.12,
                          decoration: BoxDecoration(
                            color: AppColors.mint,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(
                              '2',
                              style: theme.titleLarge?.copyWith(
                                color: AppColors.accent,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppText.donationAmountTitle,
                                style: theme.titleSmall,
                              ),
                              Text(
                                AppText.donationAmountSubtitle,
                                style: theme.bodySmall?.copyWith(color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),
          CustomTextInput(
              hintText: "0",
              controller: controller,
            validator: Validation.validateDonationAmount,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.allow(
                RegExp(r'^(?!0[0-9])\d*\.?\d{0,2}$'),
              ),
            ],
            suffixIcon: Icon(LucideIcons.banknote),
          )

        ],
      ),
    );
  }
}