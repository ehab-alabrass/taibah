part of 'get_prayers_bloc.dart';

@immutable
abstract class GetPrayersState {}

class GetPrayersInitial extends GetPrayersState {}

class GetPrayersSuccess extends GetPrayersState {
  final PrayersEntity entity;

  GetPrayersSuccess({required this.entity});
}
class GetPrayersLoading extends GetPrayersState {}
class GetPrayersFailed extends GetPrayersState {
  final String message;

  GetPrayersFailed({required this.message});
}
