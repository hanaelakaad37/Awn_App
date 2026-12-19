import 'package:awn/core/di/app_di.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../../core/theme/app_colors/app_colors.dart';
import '../../../../../core/widgets/custom_button.dart';
import '../manager/financial_donation_bloc.dart';

class DonationPaymentWebViewScreen extends StatefulWidget {
  final String paymentUrl;
  final int donationId;

  const DonationPaymentWebViewScreen({
    super.key,
    required this.paymentUrl,
    required this.donationId,
  });

  @override
  State<DonationPaymentWebViewScreen> createState() =>
      _DonationPaymentWebViewScreenState();
}

class _DonationPaymentWebViewScreenState
    extends State<DonationPaymentWebViewScreen> {
  late WebViewController _controller;

  bool isLoading = true;
  bool isCheckingPayment = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeWebView();
  }

  Future<void> _initializeWebView() async {
    final uri = Uri.tryParse(widget.paymentUrl);

    if (uri == null || (uri.scheme != 'https' && uri.scheme != 'http')) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'رابط الدفع غير صحيح';
      });
      return;
    }

    try {
      _controller = WebViewController();

      await _controller.setJavaScriptMode(JavaScriptMode.unrestricted);

      await _controller.setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) {
            if (!mounted) return;

            setState(() {
              isLoading = true;
            });
          },
          onPageFinished: (url) {
            if (!mounted) return;

            setState(() {
              isLoading = false;
            });

            final lowerUrl = url.toLowerCase();
            if (lowerUrl.contains('success=true') ||
                lowerUrl.contains('txn_response_code=approved') ||
                lowerUrl.contains('approved=true')) {
              getIt<ProfileBloc>().add(GetProfileEvent());
              Navigator.pop(context, true);
              return;
            }

            _checkPaymentStatus();
          },
          onWebResourceError: (error) {
            if (!mounted) return;

            setState(() {
              isLoading = false;
              errorMessage = 'حدث خطأ أثناء تحميل صفحة الدفع';
            });
          },
        ),
      );

      await _controller.loadRequest(uri);

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = 'تعذر فتح صفحة الدفع';
      });
    }
  }

  void _checkPaymentStatus() {
    if (isCheckingPayment || !mounted) return;

    setState(() {
      isCheckingPayment = true;
    });

    context.read<FinancialDonationBloc>().add(
      GetDonationDetailsEvent(donationId: widget.donationId),
    );
  }

  Future<void> _handleBack() async {
    if (errorMessage != null) {
      Navigator.pop(context, false);
      return;
    }

    if (await _controller.canGoBack()) {
      await _controller.goBack();
    } else if (mounted) {
      Navigator.pop(context, false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return BlocListener<FinancialDonationBloc, FinancialDonationState>(
      listenWhen: (previous, current) {
        return current is GetDonationDetailsSuccess ||
            current is GetDonationDetailsFailure;
      },
      listener: (context, state) {
        if (state is GetDonationDetailsSuccess) {
          if (!mounted) return;

          setState(() {
            isCheckingPayment = false;
          });

          final status = state.donation.status.toLowerCase().trim();

          final isSuccessful =
              status == 'success' ||
              status == 'paid' ||
              status == 'approved' ||
              status == 'completed' ||
              status == 'succeeded' ||
              status == '1' ||
              status == '2' ||
              status == 'true';

          if (isSuccessful) {
            getIt<ProfileBloc>().add(GetProfileEvent());
            Navigator.pop(context, true);
          }
        }

        if (state is GetDonationDetailsFailure) {
          if (!mounted) return;

          setState(() {
            isCheckingPayment = false;
          });

          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: _handleBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
          centerTitle: true,
          title: Text('إتمام الدفع', style: theme.titleSmall),
        ),
        body: errorMessage != null
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        color: AppColors.error,
                        size: 48,
                      ),
                      const SizedBox(height: 12),
                      Text(errorMessage!, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      CustomButton(
                        onPressed: () {
                          setState(() {
                            errorMessage = null;
                            isLoading = true;
                          });

                          _initializeWebView();
                        },
                        text: 'إعادة المحاولة',
                        radius: 16,
                        width: 150,
                        height: 50,
                      ),
                    ],
                  ),
                ),
              )
            : Stack(
                children: [
                  WebViewWidget(controller: _controller),
                  if (isLoading)
                    const LinearProgressIndicator(color: AppColors.accent),
                ],
              ),
      ),
    );
  }
}
