import 'package:awn/core/di/app_di.dart';
import 'package:awn/core/widgets/custom_button.dart';
import 'package:awn/modules/Layout/financial_donation/domain/entities/request_create_donation_entity.dart';
import 'package:awn/modules/Layout/financial_donation/presentation/manager/financial_donation_bloc.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:awn/modules/Layout/financial_donation/presentation/screens/widgets/donation_amount_widget.dart';
import 'package:awn/modules/Layout/financial_donation/presentation/screens/widgets/donation_purpose_widget.dart';
import 'package:awn/modules/Layout/financial_donation/presentation/screens/widgets/payment_method.dart';
import 'package:awn/modules/Layout/financial_donation/presentation/screens/widgets/payment_stepper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/snackbar/Snackbar_service.dart';
import '../../../../../core/validation/validation.dart';
import 'donation_payment_webview_screen.dart';
import '../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../core/theme/text/app_text.dart';

class PaymentScreen extends StatefulWidget {
  final int? campaignId;
  final String? campaignName;

  const PaymentScreen({super.key, this.campaignId, this.campaignName});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  int currentStep = -1;
  String? selectedDonation;
  String? selectedPayment;
  DonationType? selectedDonationType;

  final TextEditingController _donationAmountController =
      TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.campaignId != null) {
      selectedDonationType = DonationType.campaign;
      selectedDonation = widget.campaignId.toString();
    }

    _donationAmountController.addListener(updateStep);
  }

  void updateStep() {
    if (!mounted) return;

    setState(() {
      if (selectedDonationType == null) {
        currentStep = -1;
      } else if ((double.tryParse(_donationAmountController.text) ?? 0) <= 0) {
        currentStep = 0;
      } else if (selectedPayment == null) {
        currentStep = 1;
      } else {
        currentStep = 2;
      }
    });
  }

  void _createDonation() {
    final purposeError = Validation.validateDonationPurpose(
      selectedDonationType != null,
    );

    if (purposeError != null) {
      BotToastService.showErrorMessage(purposeError);
      return;
    }

    if (selectedDonationType == DonationType.campaign) {
      final campaignError = Validation.validateCampaigns(selectedDonation);

      if (campaignError != null) {
        BotToastService.showErrorMessage(campaignError);
        return;
      }
    }

    final amountError = Validation.validateDonationAmount(
      _donationAmountController.text,
    );

    if (amountError != null) {
      BotToastService.showErrorMessage(amountError);
      return;
    }

    final paymentError = Validation.validatePaymentMethod(selectedPayment);

    if (paymentError != null) {
      BotToastService.showErrorMessage(paymentError);
      return;
    }

    final int? campaignId = selectedDonationType == DonationType.general
        ? null
        : int.tryParse(selectedDonation ?? '');

    final request = RequestCreateDonationEntity(
      amount: double.parse(_donationAmountController.text.trim()),
      campaignId: campaignId,
      paymentMethod: 3,
    );

    context.read<FinancialDonationBloc>().add(
      CreateDonationEvent(data: request),
    );
  }

  @override
  void dispose() {
    _donationAmountController.removeListener(updateStep);
    _donationAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return BlocConsumer<FinancialDonationBloc, FinancialDonationState>(
      listenWhen: (previous, current) {
        return current is FinancialDonationFailure ||
            current is CreateDonationSuccess;
      },
      listener: (context, state) async {
        if (state is FinancialDonationFailure) {
          BotToastService.showErrorMessage(state.message);
        }

        if (state is CreateDonationSuccess) {
          final donation = state.donation;
          final paymentUrl = donation.paymentUrl;

          if (paymentUrl == null || paymentUrl.isEmpty) {
            BotToastService.showErrorMessage(
              'تم إنشاء التبرع ولكن رابط الدفع غير متاح',
            );
            return;
          }

          final financialDonationBloc = context.read<FinancialDonationBloc>();

          final navigator = Navigator.of(context);

          final paymentSuccess = await Navigator.push<bool>(
            context,
            MaterialPageRoute(
              builder: (routeContext) => BlocProvider.value(
                value: financialDonationBloc,
                child: DonationPaymentWebViewScreen(
                  paymentUrl: paymentUrl,
                  donationId: donation.donationId,
                ),
              ),
            ),
          );

          getIt<ProfileBloc>().add(GetProfileEvent());

          if (paymentSuccess == true && mounted) {
            navigator.pop(true);
          }
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.all(4.0),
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
            title: Column(
              spacing: 8,
              children: [
                Text(AppText.paymentTitle, style: theme.titleSmall),
                Text(
                  AppText.paymentSubtitle,
                  style: theme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  DonationStepper(currentStep: currentStep),

                  DonationPurposeWidget(
                    initialType: widget.campaignId != null
                        ? DonationType.campaign
                        : null,
                    initialCampaign: widget.campaignId?.toString(),
                    disableGeneral: widget.campaignId != null,
                    onChanged: (type, campaign, value) {
                      selectedDonationType = type;
                      selectedDonation = value;
                      updateStep();
                    },
                  ),

                  const SizedBox(height: 12),

                  DonationAmountWidget(controller: _donationAmountController),

                  const SizedBox(height: 12),

                  PaymentMethodWidget(
                    onChanged: (method) {
                      selectedPayment = 'Card';
                      updateStep();
                    },
                  ),

                  const SizedBox(height: 12),

                  CustomButton(
                    onPressed: _createDonation,
                    text: AppText.paymentBtn,
                    radius: 16,
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.064,
                    btnColor: AppColors.accent,
                    btnTextColor: AppColors.white,
                    fontsize: 16,
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
