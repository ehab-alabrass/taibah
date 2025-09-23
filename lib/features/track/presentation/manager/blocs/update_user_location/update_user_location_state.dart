part of 'update_user_location_bloc.dart';

@immutable
abstract class UpdateUserLocationState {}

class UpdateUserLocationInitial extends UpdateUserLocationState {}
class UpdateUserLocationLoading extends UpdateUserLocationState {}
class UpdateUserLocationSuccess extends UpdateUserLocationState {
}
class UpdateUserLocationFailed extends UpdateUserLocationState {
  final String message ;

  UpdateUserLocationFailed({required this.message});
}