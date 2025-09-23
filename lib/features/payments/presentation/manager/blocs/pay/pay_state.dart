part of 'pay_bloc.dart';

@immutable
abstract class PayState {}

class PayInitial extends PayState {}

class PaySuccess extends PayState {
  final String message;

  PaySuccess({required this.message});
}
class PayLoading extends PayState {}
class PayFailed extends PayState {
  final String message;

  PayFailed({required this.message});
}