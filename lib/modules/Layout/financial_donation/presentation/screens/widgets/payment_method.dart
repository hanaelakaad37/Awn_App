import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../../core/theme/text/app_text.dart';
import 'donation_option_card.dart';

enum PaymentMethod { card }

class PaymentMethodWidget extends StatefulWidget {
  final void Function(PaymentMethod method)? onChanged;

  const PaymentMethodWidget({super.key, this.onChanged});

  @override
  State<PaymentMethodWidget> createState() => _PaymentMethodWidgetState();
}

class _PaymentMethodWidgetState extends State<PaymentMethodWidget> {
  PaymentMethod? selectedMethod;

  void _onPaymentMethodChanged(PaymentMethod method) {
    setState(() {
      selectedMethod = method;
    });

    widget.onChanged?.call(method);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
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
                    '3',
                    style: theme.titleLarge?.copyWith(color: AppColors.accent),
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppText.paymentMethodTitle, style: theme.titleSmall),
                    const SizedBox(height: 8),
                    Text(
                      AppText.paymentMethodSubtitle,
                      style: theme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          DonationOptionCard(
            title: AppText.bankCard,
            subtitle: AppText.cardDescription,
            icon: Icons.credit_card_outlined,
            isSelected: selectedMethod == PaymentMethod.card,
            onTap: () {
              _onPaymentMethodChanged(PaymentMethod.card);
            },
          ),
        ],
      ),
    );
  }
}
