part of 'send_request_bloc.dart';

@immutable
abstract class SendRequestState {}

class SendRequestInitial extends SendRequestState {}

class SendRequestSuccess extends SendRequestState {
  final String message;

  SendRequestSuccess({required this.message});
}
class SendRequestLoading extends SendRequestState{}
class SendRequestFailed extends SendRequestState{
  final String message ;

  SendRequestFailed({required this.message});
}