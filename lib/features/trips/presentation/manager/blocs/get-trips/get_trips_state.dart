part of 'get_trips_bloc.dart';

@immutable
abstract class GetTripsState {}

class GetTripsInitial extends GetTripsState {}

class GetTripsSuccess extends GetTripsState {
  final TripsEntity entity;

  GetTripsSuccess({required this.entity});
}
class GetTripsLoading extends GetTripsState{}
class GetTripsFailed extends GetTripsState{
  final String message ;

  GetTripsFailed({required this.message});
}