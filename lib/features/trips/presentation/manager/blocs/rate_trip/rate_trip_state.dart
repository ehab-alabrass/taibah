part of 'rate_trip_bloc.dart';

@immutable
abstract class RateTripState {}

class RateTripInitial extends RateTripState {}
class RateTripSuccess extends RateTripState {
  final String message;

  RateTripSuccess({required this.message});
}
class RateTripLoading extends RateTripState{}
class RateTripFailed extends RateTripState{
  final String message ;

  RateTripFailed({required this.message});
}