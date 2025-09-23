import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/data/data_sources/remote/trips_remote_data_source.dart';
import 'package:taibah/features/trips/domain/entities/show_trip_entity.dart';
import 'package:taibah/features/trips/domain/entities/trips_entity.dart';
import 'package:taibah/features/trips/domain/repositories/trips_repository.dart';

import '../../../../core/params/rating_param.dart';
import '../../domain/entities/guide_trip_entity.dart';

class TripsRepositoryImpl extends TripsRepository {
  final TripsRemoteDataSource remoteDataSource;

  TripsRepositoryImpl({required this.remoteDataSource});


  @override
  Future<Either<Failure,TripsEntity>> getTrips() async {
    try {
      final response = await remoteDataSource.getTrips();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }on InternetException{
      return Left(InternetFailure());
    }
  }

  @override
  Future<Either<Failure, ShowTripEntity>> showTrip(int id) async{
    try {
      final response = await remoteDataSource.showTrip(id);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> rateGuide(RatingParam param, int id) async{
    try {
      final response = await remoteDataSource.rateGuide(param,id);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> rateTrip(RatingParam param, int id) async{
    try {
      final response = await remoteDataSource.rateTrip(param,id);
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure,TripGuideEntity>> showGuideTrip()async {
    try {
      final response = await remoteDataSource.showGuideTrip();
      return Right(response);
    } on ServerException {
      return Left(ServerFailure());
    }
  }


}
