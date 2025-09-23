part of 'rate_guide_bloc.dart';

@immutable
abstract class RateGuideState {}

class RateGuideInitial extends RateGuideState {}
class RateGuideSuccess extends RateGuideState {
  final String message;

  RateGuideSuccess({required this.message});
}
class RateGuideLoading extends RateGuideState{}
class RateGuideFailed extends RateGuideState{
  final String message ;

  RateGuideFailed({required this.message});
}