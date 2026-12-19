import 'package:awn/core/auth_handler/auth_handler_interface.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/profile/data/data_source/profile_local_data_source.dart';
import 'package:awn/modules/Layout/profile/domain/entities/profile_entity.dart';
import 'package:awn/modules/Layout/profile/domain/entities/donation_summary_entity.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/add_img_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/delete_image_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/edit_profile_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/get_cached_profile_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/logout_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/get_profile_use_case.dart';
import 'package:awn/modules/Layout/profile/domain/use_cases/get_donation_summary_use_case.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_it/get_it.dart';

import '../../../../../core/services/FirebaseMessagingService/firebase_messaging_service.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc() : super(ProfileInitial()) {
    on<GetProfileEvent>(_onGetProfileEvent);
    on<GetDonationSummaryEvent>(_onGetDonationSummary);
    on<LogoutEvent>(_onLogoutEvent);
    on<UpdateProfileEvent>(_onUpdateProfileEvent);
    on<UploadProfileImageEvent>(_onUploadProfileImageEvent);
    on<DeleteProfileImageEvent>(_onDeleteProfileImageEvent);
  }

  int _getProfileRequestId = 0;

  ProfileEntity? _getCurrentProfile() {
    final currentState = state;

    if (currentState is ProfileSuccess) {
      return currentState.profile;
    }

    if (currentState is UpdateProfileLoading) {
      return currentState.profile;
    }

    if (currentState is UpdateProfileSuccess) {
      return currentState.profile;
    }

    if (currentState is UpdateProfileError) {
      return currentState.profile;
    }

    if (currentState is ProfileImageLoading) {
      return currentState.profile;
    }

    if (currentState is ProfileImageSuccess) {
      return currentState.profile;
    }

    if (currentState is ProfileImageError) {
      return currentState.profile;
    }

    return null;
  }

  ProfileSuccess? _getCurrentSuccess() {
    final currentState = state;

    if (currentState is ProfileSuccess) {
      return currentState;
    }

    return null;
  }

  Future<void> _onGetProfileEvent(
    GetProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final requestId = ++_getProfileRequestId;

    final cachedProfile = GetIt.I<GetCachedProfileUseCase>()();

    if (cachedProfile != null) {
      emit(ProfileSuccess(cachedProfile));

      final now = DateTime.now();

      add(
        GetDonationSummaryEvent(
          userId: cachedProfile.id,
          year: now.year,
          month: now.month,
        ),
      );
    } else {
      emit(ProfileLoading());
    }

    final result = await GetIt.I<GetProfileUseCase>()();

    if (emit.isDone || requestId != _getProfileRequestId) return;

    if (result is SuccessRequest<ProfileEntity>) {
      final currentSuccess = _getCurrentSuccess();

      await GetIt.I<ProfileLocalDataSource>().cacheProfile(result.data);

      emit(
        ProfileSuccess(
          result.data,
          donationSummary: currentSuccess?.donationSummary,
          isSummaryLoading: currentSuccess?.isSummaryLoading ?? false,
          summaryError: currentSuccess?.summaryError,
        ),
      );

      final now = DateTime.now();

      add(
        GetDonationSummaryEvent(
          userId: result.data.id,
          year: now.year,
          month: now.month,
        ),
      );
    } else if (result is FailureRequest) {
      // Keep cached profile visible if it exists.
      if (_getCurrentProfile() == null) {
        emit(
          ProfileError(result.exception.message ?? 'فشل جلب بيانات البروفايل'),
        );
      }
    }
  }

  Future<void> _onGetDonationSummary(
    GetDonationSummaryEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final currentState = state;

    if (currentState is! ProfileSuccess) return;

    emit(
      currentState.copyWith(isSummaryLoading: true, clearSummaryError: true),
    );

    final result = await GetIt.I<GetDonationSummaryUseCase>()(
      userId: event.userId,
      year: event.year,
      month: event.month,
    );

    final latestState = state;

    if (latestState is! ProfileSuccess) return;

    if (result is SuccessRequest<DonationSummaryEntity>) {
      emit(
        latestState.copyWith(
          donationSummary: result.data,
          isSummaryLoading: false,
          clearSummaryError: true,
        ),
      );
    } else if (result is FailureRequest) {
      emit(
        latestState.copyWith(
          isSummaryLoading: false,
          summaryError: result.exception.message ?? 'فشل جلب إحصائيات التبرعات',
        ),
      );
    }
  }

  Future<void> _onUpdateProfileEvent(
    UpdateProfileEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final previousProfile = _getCurrentProfile();
    final previousSuccess = _getCurrentSuccess();

    emit(UpdateProfileLoading(event.data));

    final result = await GetIt.I<EditProfileUseCase>()(data: event.data);

    if (emit.isDone) return;

    if (result is SuccessRequest<ProfileEntity>) {
      await GetIt.I<ProfileLocalDataSource>().cacheProfile(result.data);

      emit(UpdateProfileSuccess(result.data));

      emit(
        ProfileSuccess(
          result.data,
          donationSummary: previousSuccess?.donationSummary,
          isSummaryLoading: previousSuccess?.isSummaryLoading ?? false,
          summaryError: previousSuccess?.summaryError,
        ),
      );
    } else if (result is FailureRequest) {
      emit(
        UpdateProfileError(
          profile: previousProfile ?? event.data,
          message: result.exception.message ?? 'فشل تعديل البيانات الشخصية',
        ),
      );
    }
  }

// Logout
  Future<void> _onLogoutEvent(
      LogoutEvent event,
      Emitter<ProfileState> emit,
      ) async {
    emit(LogoutLoading());

    final authHandler = GetIt.I<AuthHandlerInterface>();

    try {
      try {
        await FcmServices.instance.unregisterCurrentDeviceToken();
      } catch (e) {
        debugPrint('FCM unregister failed: $e');
      }

      final refreshToken = await authHandler.getRefreshToken();

      if (refreshToken != null && refreshToken.isNotEmpty) {
        await GetIt.I<LogoutUseCase>()(refreshToken: refreshToken);
      }
    } catch (e) {
      debugPrint('Logout API failed: $e');
    }

    // 3. Clear local session
    try {
      await authHandler.clearToken();
      await GetIt.I<ProfileLocalDataSource>().clearCachedProfile();
    } catch (e) {
      debugPrint('Clear session failed: $e');
    }

    emit(LogoutSuccess());
  }
  Future<void> _onUploadProfileImageEvent(
    UploadProfileImageEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final previousProfile = _getCurrentProfile();
    final previousSuccess = _getCurrentSuccess();

    emit(ProfileImageLoading(profile: previousProfile));

    final result = await GetIt.I<AddImgUsecase>()(imgPath: event.imgPath);

    if (emit.isDone) return;

    if (result is SuccessRequest<ProfileEntity>) {
      await GetIt.I<ProfileLocalDataSource>().cacheProfile(result.data);

      emit(ProfileImageSuccess(result.data));

      emit(
        ProfileSuccess(
          result.data,
          donationSummary: previousSuccess?.donationSummary,
          isSummaryLoading: previousSuccess?.isSummaryLoading ?? false,
          summaryError: previousSuccess?.summaryError,
        ),
      );
    } else if (result is FailureRequest) {
      emit(
        ProfileImageError(
          result.exception.message ?? 'فشل رفع صورة البروفايل',
          profile: previousProfile,
        ),
      );
    }
  }

  Future<void> _onDeleteProfileImageEvent(
    DeleteProfileImageEvent event,
    Emitter<ProfileState> emit,
  ) async {
    final previousProfile = _getCurrentProfile();
    final previousSuccess = _getCurrentSuccess();

    emit(ProfileImageLoading(profile: previousProfile));

    final result = await GetIt.I<DeleteImageUseCase>()();

    if (emit.isDone) return;

    if (result is SuccessRequest<ProfileEntity>) {
      await GetIt.I<ProfileLocalDataSource>().cacheProfile(result.data);

      emit(ProfileImageSuccess(result.data));

      emit(
        ProfileSuccess(
          result.data,
          donationSummary: previousSuccess?.donationSummary,
          isSummaryLoading: previousSuccess?.isSummaryLoading ?? false,
          summaryError: previousSuccess?.summaryError,
        ),
      );
    } else if (result is FailureRequest) {
      emit(
        ProfileImageError(
          result.exception.message ?? 'فشل حذف صورة البروفايل',
          profile: previousProfile,
        ),
      );
    }
  }
}
