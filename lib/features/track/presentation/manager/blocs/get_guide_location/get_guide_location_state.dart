part of 'get_guide_location_bloc.dart';

@immutable
abstract class GetGuideLocationState {}

class GetGuideLocationInitial extends GetGuideLocationState {}
class GetGuideLocationLoading extends GetGuideLocationState {}
class GetGuideLocationSuccess extends GetGuideLocationState {
  final GuideLocationEntity entity;

  GetGuideLocationSuccess({required this.entity});
}
class GetGuideLocationFailed extends GetGuideLocationState {
  final String message ;

  GetGuideLocationFailed({required this.message});
}