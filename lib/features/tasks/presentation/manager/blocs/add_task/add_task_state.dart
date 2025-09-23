part of 'add_task_bloc.dart';

@immutable
abstract class AddTaskState {}

class AddTaskInitial extends AddTaskState {}

class AddTaskSuccess extends AddTaskState {
  final String message;

  AddTaskSuccess({required this.message});
}
class AddTaskLoading extends AddTaskState {}
class AddTaskFailed extends AddTaskState {
  final String message;

  AddTaskFailed({required this.message});
}