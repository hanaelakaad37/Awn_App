import 'package:bloc/bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:awn/modules/Layout/items_donation/domain/use_cases/item_donation_use_case.dart';

import '../../domain/entities/request_item_donation_entity.dart';

part 'item_donation_event.dart';
part 'item_donation_state.dart';

class ItemDonationBloc extends Bloc<ItemDonationEvent, ItemDonationState> {
  ItemDonationBloc() : super(ItemDonationInitial()) {
    on<AddItemDonationEvent>(_addItemDonation);
  }

  Future<void> _addItemDonation(
    AddItemDonationEvent event,
    Emitter<ItemDonationState> emit,
  ) async {
    emit(ItemDonationLoading());

    final result = await GetIt.I<ItemDonationUseCase>()(data: event.data);

    if (result is SuccessRequest<ItemDonationEntity>) {
      emit(ItemDonationSuccess(data: result.data));
    } else if (result is FailureRequest) {
      emit(ItemDonationFailure(message: result.exception.message ?? "فشل إضافة التبرع"));
    }
  }
}
