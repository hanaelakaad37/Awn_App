part of 'item_donation_bloc.dart';

sealed class ItemDonationState {}

final class ItemDonationInitial extends ItemDonationState {}

final class ItemDonationLoading extends ItemDonationState {}

final class ItemDonationSuccess extends ItemDonationState {
  final ItemDonationEntity data;

  ItemDonationSuccess({required this.data});
}

final class ItemDonationFailure extends ItemDonationState {
  final String message;

  ItemDonationFailure({required this.message});
}