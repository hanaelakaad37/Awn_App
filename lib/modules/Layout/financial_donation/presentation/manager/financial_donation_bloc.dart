
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';
import 'package:awn/core/network/api_results.dart';

import '../../domain/entities/request_create_donation_entity.dart';
import '../../domain/entities/create_donation_entity.dart';
import '../../domain/entities/donation_details_entity.dart';
import '../../domain/use_cases/create_donation_usecase.dart';
import '../../domain/use_cases/get_donation_status_usecase.dart';

part 'financial_donation_event.dart';
part 'financial_donation_state.dart';

class FinancialDonationBloc
    extends Bloc<FinancialDonationEvent, FinancialDonationState> {
  FinancialDonationBloc() : super(FinancialDonationInitial()) {
    on<CreateDonationEvent>(_createDonation);
    on<GetDonationDetailsEvent>(_getDonationDetails);
  }

  Future<void> _createDonation(
      CreateDonationEvent event,
      Emitter<FinancialDonationState> emit,
      ) async {
    emit(FinancialDonationLoading());

    final result = await GetIt.I<CreateDonationUseCase>()(
      data: event.data,
    );

    if (result is SuccessRequest<CreateDonationEntity>) {
      emit(CreateDonationSuccess(donation: result.data));
    } else if (result is FailureRequest) {
      emit(
        FinancialDonationFailure(
          message: result.exception.message ?? 'فشل إنشاء التبرع',
        ),
      );
    }
  }

  Future<void> _getDonationDetails(
      GetDonationDetailsEvent event,
      Emitter<FinancialDonationState> emit,
      ) async {
    emit(GetDonationDetailsLoading());

    final result = await GetIt.I<GetDonationDetailsUseCase>()(
      donationId: event.donationId,
    );

    if (result is SuccessRequest<DonationDetailsEntity>) {
      emit(GetDonationDetailsSuccess(donation: result.data));
    } else if (result is FailureRequest) {
      emit(
        GetDonationDetailsFailure(
          message: result.exception.message ?? 'فشل التحقق من حالة التبرع',
        ),
      );
    }
  }
}
