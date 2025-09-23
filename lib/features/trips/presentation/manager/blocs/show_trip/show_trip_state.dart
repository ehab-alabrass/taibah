part of 'show_trip_bloc.dart';

@immutable
abstract class ShowTripState {}

class ShowTripInitial extends ShowTripState {}
class ShowTripSuccess extends ShowTripState {
  final ShowTripEntity entity;

  ShowTripSuccess({required this.entity});
}
class ShowTripLoading extends ShowTripState{}
class ShowTripFailed extends ShowTripState{
  final String message ;

  ShowTripFailed({required this.message});
}