part of 'refresh_bloc.dart';

@immutable
abstract class RefreshState {}

class RefreshInitial extends RefreshState {}
class RefreshLoading extends RefreshState {}

class RefreshSuccess extends RefreshState {
}

class RefreshFailed extends RefreshState {
  final String message;
  RefreshFailed({required this.message});
}
