part of 'has_request_bloc.dart';

@immutable
abstract class HasRequestState {}

class HasRequestInitial extends HasRequestState {}

class HasRequestSuccess extends HasRequestState {
  final HasRequestEntity entity;

  HasRequestSuccess({required this.entity});
}
class HasRequestLoading extends HasRequestState{}
class HasRequestFailed extends HasRequestState{
  final String message ;

  HasRequestFailed({required this.message});
}