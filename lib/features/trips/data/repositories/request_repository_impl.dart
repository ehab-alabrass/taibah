import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/request_param.dart';
import 'package:taibah/features/trips/data/data_sources/remote/request_remote_data_source.dart';
import 'package:taibah/features/trips/domain/entities/has_request_entity.dart';
import 'package:taibah/features/trips/domain/entities/show_request_entity.dart';
import 'package:taibah/features/trips/domain/repositories/request_repository.dart';

class RequestRepositoryImpl extends RequestRepository{
  final RequestRemoteDataSource remoteDataSource;

  RequestRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, Unit>> sendRequest(RequestParam param, int tripID,int transportId,int hotelMakkahID,int hotelMadinahID) async{
   try{
     final response = await remoteDataSource.sendRequest(param, tripID,transportId,hotelMakkahID,hotelMadinahID);
     return Right(response);
   }on ServerException{
     return Left(ServerFailure());
   }on UnExpectedException{
     return Left(UnExpectedFailure());
   }
  }

  @override
  Future<Either<Failure, ShowRequestEntity>> showRequest()async {
    try{
      final response = await remoteDataSource.showRequest();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, HasRequestEntity>> hasRequest()async {
    try{
      final response = await remoteDataSource.hasRequest();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

}