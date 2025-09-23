import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';

abstract class PaymentRepository{
  Future<Either<Failure,String?>> createPaymentIntent(int amount,String currency);
  Future<Either<Failure,Unit>> makePayment(int amount,String currency,int requestID);

}