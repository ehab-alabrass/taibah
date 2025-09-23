part of 'send_message_bloc.dart';

@immutable
abstract class SendMessageState {}

class SendMessageInitial extends SendMessageState {}

class SendMessageLoading extends SendMessageState {}

class SendMessageSuccess extends SendMessageState {
  final String message;

  SendMessageSuccess({required this.message});
}

class SendMessageFailed extends SendMessageState {
  final String message;

  SendMessageFailed({required this.message});
}

