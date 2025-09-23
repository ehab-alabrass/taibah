part of 'done_task_bloc.dart';

@immutable
abstract class DoneTaskState {}

class DoneTaskInitial extends DoneTaskState {}

class DoneTaskSuccess extends DoneTaskState {
  final String message;

  DoneTaskSuccess({required this.message});
}
class DoneTaskLoading extends DoneTaskState {}
class DoneTaskFailed extends DoneTaskState {
  final String message;

  DoneTaskFailed({required this.message});
}