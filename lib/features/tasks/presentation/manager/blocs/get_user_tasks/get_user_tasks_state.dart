part of 'get_user_tasks_bloc.dart';

@immutable
abstract class GetUserTasksState {}

class GetUserTasksInitial extends GetUserTasksState {}

class GetUserTasksSuccess extends GetUserTasksState {
  final UserTasksEntity entity;

  GetUserTasksSuccess({required this.entity});
}
class GetUserTasksLoading extends GetUserTasksState {}
class GetUserTasksFailed extends GetUserTasksState {
  final String message;

  GetUserTasksFailed({required this.message});
}
