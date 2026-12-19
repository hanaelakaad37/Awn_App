part of 'campaigns_bloc.dart';

class CampaignsState extends Equatable {
  final List<CategoryEntity> categories;
  final List<CampaignEntity> campaigns;
  final List<CampaignEntity> homeCampaigns;

  final List<CampaignEntity> inKindCampaigns;
  final bool inKindCampaignsLoading;
  final bool inKindCampaignsLoaded;
  final String? inKindCampaignsError;

  final bool categoriesLoading;
  final bool campaignsLoading;
  final bool homeLoading;
  final bool isLoadingMore;

  final bool categoriesLoaded;
  final bool campaignsLoaded;
  final bool homeCampaignsLoaded;

  final bool hasMore;
  final int currentPage;
  final int? selectedCategoryId;

  final String? categoriesError;
  final String? campaignsError;
  final String? homeError;

  const CampaignsState({
    this.categories = const [],
    this.campaigns = const [],
    this.homeCampaigns = const [],

    this.inKindCampaigns = const [],
    this.inKindCampaignsLoading = false,
    this.inKindCampaignsLoaded = false,
    this.inKindCampaignsError,

    this.categoriesLoading = false,
    this.campaignsLoading = false,
    this.homeLoading = false,
    this.isLoadingMore = false,

    this.categoriesLoaded = false,
    this.campaignsLoaded = false,
    this.homeCampaignsLoaded = false,

    this.hasMore = true,
    this.currentPage = 1,
    this.selectedCategoryId,

    this.categoriesError,
    this.campaignsError,
    this.homeError,
  });

  CampaignsState copyWith({
    List<CategoryEntity>? categories,
    List<CampaignEntity>? campaigns,
    List<CampaignEntity>? homeCampaigns,

    List<CampaignEntity>? inKindCampaigns,
    bool? inKindCampaignsLoading,
    bool? inKindCampaignsLoaded,
    String? inKindCampaignsError,
    bool clearInKindCampaignsError = false,

    bool? categoriesLoading,
    bool? campaignsLoading,
    bool? homeLoading,
    bool? isLoadingMore,

    bool? categoriesLoaded,
    bool? campaignsLoaded,
    bool? homeCampaignsLoaded,

    bool? hasMore,
    int? currentPage,
    int? selectedCategoryId,
    bool clearSelectedCategoryId = false,

    String? categoriesError,
    bool clearCategoriesError = false,
    String? campaignsError,
    bool clearCampaignsError = false,
    String? homeError,
    bool clearHomeError = false,
  }) {
    return CampaignsState(
      categories: categories ?? this.categories,
      campaigns: campaigns ?? this.campaigns,
      homeCampaigns: homeCampaigns ?? this.homeCampaigns,

      inKindCampaigns: inKindCampaigns ?? this.inKindCampaigns,
      inKindCampaignsLoading:
          inKindCampaignsLoading ?? this.inKindCampaignsLoading,
      inKindCampaignsLoaded:
          inKindCampaignsLoaded ?? this.inKindCampaignsLoaded,
      inKindCampaignsError: clearInKindCampaignsError
          ? null
          : inKindCampaignsError ?? this.inKindCampaignsError,

      categoriesLoading: categoriesLoading ?? this.categoriesLoading,
      campaignsLoading: campaignsLoading ?? this.campaignsLoading,
      homeLoading: homeLoading ?? this.homeLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,

      categoriesLoaded: categoriesLoaded ?? this.categoriesLoaded,
      campaignsLoaded: campaignsLoaded ?? this.campaignsLoaded,
      homeCampaignsLoaded: homeCampaignsLoaded ?? this.homeCampaignsLoaded,

      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
      selectedCategoryId: clearSelectedCategoryId
          ? null
          : selectedCategoryId ?? this.selectedCategoryId,

      categoriesError: clearCategoriesError
          ? null
          : categoriesError ?? this.categoriesError,
      campaignsError: clearCampaignsError
          ? null
          : campaignsError ?? this.campaignsError,
      homeError: clearHomeError ? null : homeError ?? this.homeError,
    );
  }

  @override
  List<Object?> get props => [
    categories,
    campaigns,
    homeCampaigns,

    inKindCampaigns,
    inKindCampaignsLoading,
    inKindCampaignsLoaded,
    inKindCampaignsError,

    categoriesLoading,
    campaignsLoading,
    homeLoading,
    isLoadingMore,

    categoriesLoaded,
    campaignsLoaded,
    homeCampaignsLoaded,

    hasMore,
    currentPage,
    selectedCategoryId,

    categoriesError,
    campaignsError,
    homeError,
  ];
}
