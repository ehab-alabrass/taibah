import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/data/data_sources/remote/office_remote_data_source.dart';
import 'package:taibah/features/trips/domain/entities/office_entity.dart';
import 'package:taibah/features/trips/domain/entities/offices_entity.dart';
import 'package:taibah/features/trips/domain/repositories/office_repository.dart';

class OfficeRepositoryImpl extends OfficeRepository{
  final OfficeRemoteDataSource remoteDataSource;

  OfficeRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, OfficesEntity>> getOffices() async{
    try{
      final response = await remoteDataSource.getOffices();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on InternetException{
      return Left(InternetFailure());
    }
  }

  @override
  Future<Either<Failure, OfficeEntity>> showOffice(int id) async{
    try{
      final response = await remoteDataSource.showOffice(id);
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

}