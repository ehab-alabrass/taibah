part of 'login_bloc.dart';

@immutable
abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final AuthEntity entity;

  LoginSuccess({required this.entity});
}

class LoginFailed extends LoginState {
  final String message;

  LoginFailed({required this.message});
}

