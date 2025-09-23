part of 'pay_bloc.dart';

@immutable
abstract class PayEvent {}
class Pay extends PayEvent{
  final int amount;
  final String currency;
  final int requestID;

  Pay({required this.amount, required this.currency,required this.requestID});
}