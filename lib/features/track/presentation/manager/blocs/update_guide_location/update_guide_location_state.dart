part of 'update_guide_location_bloc.dart';

@immutable
abstract class UpdateGuideLocationState {}

class UpdateGuideLocationInitial extends UpdateGuideLocationState {}
class UpdateGuideLocationLoading extends UpdateGuideLocationState {}
class UpdateGuideLocationSuccess extends UpdateGuideLocationState {
}
class UpdateGuideLocationFailed extends UpdateGuideLocationState {
  final String message ;

  UpdateGuideLocationFailed({required this.message});
}