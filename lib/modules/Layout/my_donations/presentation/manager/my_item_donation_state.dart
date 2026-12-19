part of 'my_item_donation_bloc.dart';

sealed class MyItemDonationState {
  const MyItemDonationState();
}

final class MyItemDonationInitial extends MyItemDonationState {}

final class MyItemDonationLoading extends MyItemDonationState {}

final class MyItemDonationFailure extends MyItemDonationState {
  final String message;

  const MyItemDonationFailure({required this.message});
}

final class MyItemDonationSuccess extends MyItemDonationState {
  final List<ItemDonationEntity> donations;
  final int currentPage;
  final bool hasMore;
  final bool isLoadingMore;
  final String? loadMoreError;

  const MyItemDonationSuccess({
    required this.donations,
    required this.currentPage,
    required this.hasMore,
    this.isLoadingMore = false,
    this.loadMoreError,
  });
}
