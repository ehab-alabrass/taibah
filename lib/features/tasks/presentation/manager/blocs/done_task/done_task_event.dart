part of 'done_task_bloc.dart';

@immutable
abstract class DoneTaskEvent {}
class DoneTask extends DoneTaskEvent{
  final int taskID;

  DoneTask({required this.taskID});
}