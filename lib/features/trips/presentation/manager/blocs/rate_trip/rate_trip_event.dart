part of 'rate_trip_bloc.dart';

@immutable
abstract class RateTripEvent {}
class RateTrip extends RateTripEvent{
  final RatingParam param;
  final int id;

  RateTrip({required this.param, required this.id});
}