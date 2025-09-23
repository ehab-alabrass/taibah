import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/payments/data/data_sources/remote/payment_remote_data_source.dart';
import 'package:taibah/features/payments/domain/repositories/payment_repository.dart';

class PaymentRepositoryImpl extends PaymentRepository{
  final PaymentRemoteDataSource remoteDataSource;

  PaymentRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, String?>> createPaymentIntent(int amount, String currency)async {
   try{
     final response = await remoteDataSource.createPaymentIntent(amount, currency);
     return Right(response);
   }on ServerException{
     return Left(ServerFailure());
   }on UnExpectedException{
     return Left(UnExpectedFailure());
   }
  }

  @override
  Future<Either<Failure,Unit>> makePayment(int amount, String currency,int requestID) async{
    try{
      final response = await remoteDataSource.makePayment(amount, currency,requestID);
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }
  
}