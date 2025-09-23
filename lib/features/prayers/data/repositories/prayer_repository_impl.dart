import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/prayers/data/data_sources/remote/prayer_remote_data_source.dart';
import 'package:taibah/features/prayers/domain/entities/prayers_entity.dart';
import 'package:taibah/features/prayers/domain/repositories/prayer_repository.dart';

class PrayerRepositoryImpl extends PrayerRepository {
final PrayerRemoteDataSource remoteDataSource;

  PrayerRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, PrayersEntity>> getPrayers() async{
    try{
      final response = await remoteDataSource.getPrayers();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }


}