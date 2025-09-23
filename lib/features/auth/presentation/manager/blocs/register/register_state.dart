part of 'register_bloc.dart';

@immutable
abstract class RegisterState {}

class RegisterInitial extends RegisterState {}
class RegisterLoading extends RegisterState {}

class RegisterSuccess extends RegisterState {
  final AuthEntity entity;

  RegisterSuccess({required this.entity});
}

class RegisterFailed extends RegisterState {
  final String message;

  RegisterFailed({required this.message});
}
