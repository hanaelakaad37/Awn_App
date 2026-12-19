part of 'my_item_donation_bloc.dart';

sealed class MyItemDonationEvent {
  const MyItemDonationEvent();
}

final class GetMyItemDonationEvent extends MyItemDonationEvent {
  final int userId;

  const GetMyItemDonationEvent({required this.userId});
}

final class LoadMoreMyItemDonationEvent extends MyItemDonationEvent {
  const LoadMoreMyItemDonationEvent();
}
