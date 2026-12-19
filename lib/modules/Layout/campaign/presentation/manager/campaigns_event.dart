
part of 'campaigns_bloc.dart';

sealed class CampaignsEvent extends Equatable {
  const CampaignsEvent();

  @override
  List<Object?> get props => [];
}

class GetCategoriesEvent extends CampaignsEvent {
  const GetCategoriesEvent();
}

class GetCampaignsEvent extends CampaignsEvent {
  final int? categoryId;

  const GetCampaignsEvent({this.categoryId});

  @override
  List<Object?> get props => [categoryId];
}

// حملات الصفحة الرئيسية فقط
class GetHomeCampaignsEvent extends CampaignsEvent {
  const GetHomeCampaignsEvent();
}

class LoadMoreCampaignsEvent extends CampaignsEvent {
  const LoadMoreCampaignsEvent();
}


class GetInKindCampaignsEvent extends CampaignsEvent {
  const GetInKindCampaignsEvent();
}