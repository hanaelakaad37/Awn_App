part of 'financial_donation_bloc.dart';

sealed class FinancialDonationEvent extends Equatable {
  const FinancialDonationEvent();

  @override
  List<Object?> get props => [];
}

final class CreateDonationEvent extends FinancialDonationEvent {
  final RequestCreateDonationEntity data;

  const CreateDonationEvent({required this.data});

  @override
  List<Object?> get props => [data];
}

final class GetDonationDetailsEvent extends FinancialDonationEvent {
  final int donationId;

  const GetDonationDetailsEvent({required this.donationId});

  @override
  List<Object?> get props => [donationId];
}
