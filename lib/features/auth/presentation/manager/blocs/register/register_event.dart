part of 'register_bloc.dart';

@immutable
abstract class RegisterEvent {}
class DoRegister extends RegisterEvent{
  final AuthParam param;

  DoRegister({required this.param});

}
