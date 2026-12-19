
part of 'financial_donation_bloc.dart';

sealed class FinancialDonationState extends Equatable {
  const FinancialDonationState();

  @override
  List<Object?> get props => [];
}

class FinancialDonationInitial extends FinancialDonationState {
  const FinancialDonationInitial();
}

class FinancialDonationLoading extends FinancialDonationState {
  const FinancialDonationLoading();
}

class CreateDonationSuccess extends FinancialDonationState {
  final CreateDonationEntity donation;

  const CreateDonationSuccess({required this.donation});

  @override
  List<Object?> get props => [donation];
}

class FinancialDonationFailure extends FinancialDonationState {
  final String message;

  const FinancialDonationFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

class GetDonationDetailsLoading extends FinancialDonationState {
  const GetDonationDetailsLoading();
}

class GetDonationDetailsSuccess extends FinancialDonationState {
  final DonationDetailsEntity donation;

  const GetDonationDetailsSuccess({required this.donation});

  @override
  List<Object?> get props => [donation];
}

class GetDonationDetailsFailure extends FinancialDonationState {
  final String message;

  const GetDonationDetailsFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
