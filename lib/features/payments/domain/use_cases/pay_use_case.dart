import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/payments/domain/repositories/payment_repository.dart';

class PayUseCase{
  final PaymentRepository repository;

  PayUseCase({required this.repository});

  Future<Either<Failure,Unit>> call(int amount,String currency,int requestID)async =>await repository.makePayment(amount, currency, requestID);
}