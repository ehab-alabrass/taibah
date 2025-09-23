part of 'get_guide_tasks_bloc.dart';

@immutable
abstract class GetGuideTasksState {}

class GetGuideTasksInitial extends GetGuideTasksState {}

class GetGuideTasksSuccess extends GetGuideTasksState {
  final GuideTasksEntity entity;

  GetGuideTasksSuccess({required this.entity});
}
class GetGuideTasksLoading extends GetGuideTasksState {}
class GetGuideTasksFailed extends GetGuideTasksState {
  final String message;

  GetGuideTasksFailed({required this.message});
}
