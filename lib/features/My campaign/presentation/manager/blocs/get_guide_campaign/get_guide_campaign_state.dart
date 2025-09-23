part of 'get_guide_campaign_bloc.dart';

@immutable
abstract class GetGuideCampaignState {}

class GetGuideCampaignInitial extends GetGuideCampaignState {}
class GetGuideCampaignSuccess extends GetGuideCampaignState {
  final GuideCampaignEntity entity;

  GetGuideCampaignSuccess({required this.entity});
}
class GetGuideCampaignLoading extends GetGuideCampaignState {}
class GetGuideCampaignFailed extends GetGuideCampaignState {
  final String message;

  GetGuideCampaignFailed({required this.message});
}