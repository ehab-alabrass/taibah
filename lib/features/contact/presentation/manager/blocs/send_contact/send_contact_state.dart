part of 'send_contact_bloc.dart';

@immutable
abstract class SendContactState {}

class SendContactInitial extends SendContactState {}

class SendContactSuccess extends SendContactState {
  final String message;

  SendContactSuccess({required this.message});
}
class SendContactLoading extends SendContactState {}
class SendContactFailed extends SendContactState {
  final String message;

  SendContactFailed({required this.message});
}