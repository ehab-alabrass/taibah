part of 'update_user_location_bloc.dart';

@immutable
abstract class UpdateUserLocationEvent {}
class UpdateUserLocation extends UpdateUserLocationEvent{
  final LocationParam param;

  UpdateUserLocation({required this.param});
}

