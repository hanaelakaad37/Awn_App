import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:get_it/get_it.dart';
import 'package:awn/core/network/api_results.dart';
import 'package:awn/modules/Layout/campaign/domain/use_cases/get_categories_use_case.dart';

import '../../domain/entities/campaigns_entity.dart';
import '../../domain/entities/categories_entity.dart';
import '../../domain/use_cases/get_campaigns_use_case.dart';

part 'campaigns_event.dart';
part 'campaigns_state.dart';

class CampaignsBloc extends Bloc<CampaignsEvent, CampaignsState> {
  CampaignsBloc() : super(const CampaignsState()) {
    on<GetCategoriesEvent>(_onGetCategories);
    on<GetCampaignsEvent>(_onGetCampaigns);
    on<GetHomeCampaignsEvent>(_onGetHomeCampaigns);
    on<LoadMoreCampaignsEvent>(_onLoadMoreCampaigns);
    on<GetInKindCampaignsEvent>(_onGetInKindCampaigns);
  }

  static const int pageSize = 10;

  bool _isLoadingMore = false;
  bool _isLoadingCategories = false;
  bool _isLoadingHome = false;

  int _campaignRequestId = 0;

  Future<void> _onGetCategories(
    GetCategoriesEvent event,
    Emitter<CampaignsState> emit,
  ) async {
    if (_isLoadingCategories || state.categoriesLoaded) return;

    _isLoadingCategories = true;

    emit(state.copyWith(categoriesLoading: true, clearCategoriesError: true));

    try {
      final result = await GetIt.I<GetCategoriesUseCase>()();

      if (emit.isDone) return;

      if (result is SuccessRequest<List<CategoryEntity>>) {
        emit(
          state.copyWith(
            categories: result.data,
            categoriesLoading: false,
            categoriesLoaded: true,
            clearCategoriesError: true,
          ),
        );
      } else if (result is FailureRequest) {
        emit(
          state.copyWith(
            categoriesLoading: false,
            categoriesError: result.exception.message ?? 'فشل تحميل التصنيفات',
          ),
        );
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          state.copyWith(
            categoriesLoading: false,
            categoriesError: error.toString(),
          ),
        );
      }
    } finally {
      _isLoadingCategories = false;
    }
  }

  Future<void> _onGetCampaigns(
    GetCampaignsEvent event,
    Emitter<CampaignsState> emit,
  ) async {
    final requestId = ++_campaignRequestId;
    _isLoadingMore = false;

    emit(
      state.copyWith(
        campaigns: [],
        campaignsLoading: true,
        campaignsLoaded: false,
        currentPage: 1,
        hasMore: true,
        selectedCategoryId: event.categoryId,
        clearSelectedCategoryId: event.categoryId == null,
        clearCampaignsError: true,
        isLoadingMore: false,
      ),
    );

    try {
      final result = await GetIt.I<GetCampaignsUseCase>()(
        isActive: true,
        categoryId: event.categoryId,
        page: 1,
        pageSize: pageSize,
      );

      if (emit.isDone || requestId != _campaignRequestId) return;

      if (result is SuccessRequest<List<CampaignEntity>>) {
        emit(
          state.copyWith(
            campaigns: result.data,
            campaignsLoading: false,
            campaignsLoaded: true,
            currentPage: 1,
            hasMore: result.data.length == pageSize,
            clearCampaignsError: true,
          ),
        );
      } else if (result is FailureRequest) {
        emit(
          state.copyWith(
            campaignsLoading: false,
            campaignsError: result.exception.message ?? 'فشل تحميل الحملات',
          ),
        );
      }
    } catch (error) {
      if (!emit.isDone && requestId == _campaignRequestId) {
        emit(
          state.copyWith(
            campaignsLoading: false,
            campaignsError: error.toString(),
          ),
        );
      }
    }
  }

  Future<void> _onGetHomeCampaigns(
    GetHomeCampaignsEvent event,
    Emitter<CampaignsState> emit,
  ) async {
    if (_isLoadingHome || state.homeCampaignsLoaded) return;

    _isLoadingHome = true;

    emit(state.copyWith(homeLoading: true, clearHomeError: true));

    try {
      final result = await GetIt.I<GetCampaignsUseCase>()(
        isActive: true,
        page: 1,
        pageSize: 3,
      );

      if (emit.isDone) return;

      if (result is SuccessRequest<List<CampaignEntity>>) {
        emit(
          state.copyWith(
            homeCampaigns: result.data,
            homeLoading: false,
            homeCampaignsLoaded: true,
            clearHomeError: true,
          ),
        );
      } else if (result is FailureRequest) {
        emit(
          state.copyWith(
            homeLoading: false,
            homeError: result.exception.message ?? 'فشل تحميل الحملات',
          ),
        );
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(state.copyWith(homeLoading: false, homeError: error.toString()));
      }
    } finally {
      _isLoadingHome = false;
    }
  }

  // Pagination
  Future<void> _onLoadMoreCampaigns(
    LoadMoreCampaignsEvent event,
    Emitter<CampaignsState> emit,
  ) async {
    if (_isLoadingMore ||
        state.campaignsLoading ||
        !state.campaignsLoaded ||
        !state.hasMore) {
      return;
    }

    _isLoadingMore = true;

    final requestId = _campaignRequestId;
    final currentPage = state.currentPage;
    final categoryId = state.selectedCategoryId;
    final currentCampaigns = state.campaigns;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final result = await GetIt.I<GetCampaignsUseCase>()(
        isActive: true,
        categoryId: categoryId,
        page: currentPage + 1,
        pageSize: pageSize,
      );

      if (emit.isDone || requestId != _campaignRequestId) return;

      if (result is SuccessRequest<List<CampaignEntity>>) {
        emit(
          state.copyWith(
            campaigns: [...currentCampaigns, ...result.data],
            currentPage: currentPage + 1,
            hasMore: result.data.length == pageSize,
            isLoadingMore: false,
          ),
        );
      } else if (result is FailureRequest) {
        emit(state.copyWith(isLoadingMore: false));
      }
    } catch (_) {
      if (!emit.isDone && requestId == _campaignRequestId) {
        emit(state.copyWith(isLoadingMore: false));
      }
    } finally {
      _isLoadingMore = false;
    }
  }

  // In-kind donation campaigns
  Future<void> _onGetInKindCampaigns(
    GetInKindCampaignsEvent event,
    Emitter<CampaignsState> emit,
  ) async {
    if (state.inKindCampaignsLoading) return;

    emit(
      state.copyWith(
        inKindCampaignsLoading: true,
        clearInKindCampaignsError: true,
      ),
    );

    try {
      final result = await GetIt.I<GetCampaignsUseCase>()(
        isActive: true,
        page: 1,
        pageSize: pageSize,
      );

      if (emit.isDone) return;

      if (result is SuccessRequest<List<CampaignEntity>>) {
        emit(
          state.copyWith(
            inKindCampaigns: result.data,
            inKindCampaignsLoading: false,
            inKindCampaignsLoaded: true,
            clearInKindCampaignsError: true,
          ),
        );
      } else if (result is FailureRequest) {
        emit(
          state.copyWith(
            inKindCampaignsLoading: false,
            inKindCampaignsError:
                result.exception.message ?? 'فشل تحميل الحملات',
          ),
        );
      }
    } catch (error) {
      if (!emit.isDone) {
        emit(
          state.copyWith(
            inKindCampaignsLoading: false,
            inKindCampaignsError: error.toString(),
          ),
        );
      }
    }
  }
}
