part of 'get_users_locations_bloc.dart';

@immutable
abstract class GetUsersLocationsState {}

class GetUsersLocationsInitial extends GetUsersLocationsState {}
class GetUsersLocationsLoading extends GetUsersLocationsState {}
class GetUsersLocationsSuccess extends GetUsersLocationsState {
  final UsersLocationsEntity entity;

  GetUsersLocationsSuccess({required this.entity});
}
class GetUsersLocationsFailed extends GetUsersLocationsState {
  final String message ;

  GetUsersLocationsFailed({required this.message});
}