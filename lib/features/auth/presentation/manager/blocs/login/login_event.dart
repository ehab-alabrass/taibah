part of 'login_bloc.dart';

@immutable
abstract class LoginEvent {}

class DoLogin extends LoginEvent{
  final AuthParam param;

  DoLogin({required this.param});

}
