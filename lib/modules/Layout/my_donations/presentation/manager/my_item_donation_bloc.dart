import 'package:bloc/bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';

import '../../domain/use_cases/get_my_item_donations_use_case.dart';

part 'my_item_donation_event.dart';
part 'my_item_donation_state.dart';

class MyItemDonationBloc
    extends Bloc<MyItemDonationEvent, MyItemDonationState> {
  final GetMyItemDonationsUseCase _getMyItemDonationsUseCase;

  int _currentPage = 1;
  final int _pageSize = 10;
  int? _userId;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  MyItemDonationBloc()
    : _getMyItemDonationsUseCase = GetIt.I<GetMyItemDonationsUseCase>(),
      super(MyItemDonationInitial()) {
    on<GetMyItemDonationEvent>(_getMyItemDonations);
    on<LoadMoreMyItemDonationEvent>(_loadMoreMyItemDonations);
  }

  Future<void> _getMyItemDonations(
    GetMyItemDonationEvent event,
    Emitter<MyItemDonationState> emit,
  ) async {
    _userId = event.userId;
    _currentPage = 1;
    _hasMore = true;
    _isLoadingMore = false;

    emit(MyItemDonationLoading());

    final result = await _getMyItemDonationsUseCase(
      userId: _userId!,
      page: _currentPage,
      pageSize: _pageSize,
    );

    if (result is SuccessRequest<List<ItemDonationEntity>>) {
      final donations = result.data;

      _hasMore = donations.length == _pageSize;

      emit(
        MyItemDonationSuccess(
          donations: donations,
          currentPage: _currentPage,
          hasMore: _hasMore,
        ),
      );
    } else if (result is FailureRequest) {
      emit(
        MyItemDonationFailure(
          message: result.exception.message ?? 'فشل تحميل التبرعات',
        ),
      );
    }
  }

  Future<void> _loadMoreMyItemDonations(
    LoadMoreMyItemDonationEvent event,
    Emitter<MyItemDonationState> emit,
  ) async {
    if (state is! MyItemDonationSuccess) return;

    final currentState = state as MyItemDonationSuccess;

    if (!_hasMore || _isLoadingMore || _userId == null) return;

    _isLoadingMore = true;

    emit(
      MyItemDonationSuccess(
        donations: currentState.donations,
        currentPage: _currentPage,
        hasMore: _hasMore,
        isLoadingMore: true,
      ),
    );

    final nextPage = _currentPage + 1;

    final result = await _getMyItemDonationsUseCase(
      userId: _userId!,
      page: nextPage,
      pageSize: _pageSize,
    );

    _isLoadingMore = false;

    if (result is SuccessRequest<List<ItemDonationEntity>>) {
      final newDonations = result.data;

      _currentPage = nextPage;
      _hasMore = newDonations.length == _pageSize;

      emit(
        MyItemDonationSuccess(
          donations: [...currentState.donations, ...newDonations],
          currentPage: _currentPage,
          hasMore: _hasMore,
        ),
      );
    } else if (result is FailureRequest) {
      emit(
        MyItemDonationSuccess(
          donations: currentState.donations,
          currentPage: _currentPage,
          hasMore: _hasMore,
          loadMoreError:
              result.exception.message ?? 'فشل تحميل المزيد من التبرعات',
        ),
      );
    }
  }
}
