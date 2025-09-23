import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/contact_param.dart';
import 'package:taibah/features/contact/data/data_sources/remote/contact_remote_data_source.dart';
import 'package:taibah/features/contact/domain/repositories/contact_repository.dart';

class ContactRepositoryImpl extends ContactRepository{
  final ContactRemoteDataSource remoteDataSource;

  ContactRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, Unit>> storeContact(ContactParam param) async{
    try {
      final response = await remoteDataSource.sendContact(param);
    return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

}