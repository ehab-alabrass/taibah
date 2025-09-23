part of 'is_guide_bloc.dart';

@immutable
abstract class IsGuideState {}

class IsGuideInitial extends IsGuideState {}


class IsGuideSuccess extends IsGuideState {
  final IsGuideEntity entity;

  IsGuideSuccess({required this.entity});
}
class IsGuideLoading extends IsGuideState {}
class IsGuideFailed extends IsGuideState {
  final String message;

  IsGuideFailed({required this.message});
}
