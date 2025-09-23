part of 'show_request_bloc.dart';

@immutable
abstract class ShowRequestState {}

class ShowRequestInitial extends ShowRequestState {}

class ShowRequestSuccess extends ShowRequestState {
  final ShowRequestEntity entity;

  ShowRequestSuccess({required this.entity});
}
class ShowRequestLoading extends ShowRequestState{}
class ShowRequestFailed extends ShowRequestState{
  final String message ;

  ShowRequestFailed({required this.message});
}