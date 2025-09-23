part of 'show_trip_bloc.dart';

@immutable
abstract class ShowTripEvent {}
class ShowTrip extends ShowTripEvent{
  final int id;

  ShowTrip({required this.id});
}
