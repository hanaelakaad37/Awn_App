part of 'item_donation_bloc.dart';

sealed class ItemDonationEvent {}

final class AddItemDonationEvent extends ItemDonationEvent {
  final RequestItemDonationEntity data;

  AddItemDonationEvent({required this.data});
}