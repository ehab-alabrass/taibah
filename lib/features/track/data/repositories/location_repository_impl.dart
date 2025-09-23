import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/location_param.dart';
import 'package:taibah/features/track/data/data_sources/remote/location_remote_data_source.dart';
import 'package:taibah/features/track/domain/entities/guide_location_entity.dart';
import 'package:taibah/features/track/domain/entities/users_locations_entity.dart';
import 'package:taibah/features/track/domain/repositories/location_repository.dart';

class LocationRepositoryImpl extends LocationRepository{
  final LocationRemoteDataSource remoteDataSource;

  LocationRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, GuideLocationEntity>> getGuideLocation() async{
   try{
     final response = await remoteDataSource.getGuideLocation();
     return Right(response);
   }on ServerException{
     return Left(ServerFailure());
   }
  }

  @override
  Future<Either<Failure, UsersLocationsEntity>> getUsersLocations()async {
    try{
      final response = await remoteDataSource.getUsersLocations();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateUserLocation(LocationParam param) async{
    try{
      final response = await remoteDataSource.updateUserLocation(param);
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> updateGuideLocation(LocationParam param) async{
    try{
      final response = await remoteDataSource.updateGuideLocation(param);
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

}