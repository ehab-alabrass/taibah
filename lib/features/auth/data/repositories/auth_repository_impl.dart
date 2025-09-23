import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/auth_param.dart';
import 'package:taibah/features/auth/data/data_sources/remote/auth_remote_data_source.dart';
import 'package:taibah/features/auth/domain/entities/auth_entity.dart';
import 'package:taibah/main.dart';

import '../../domain/repositories/auth_repository.dart';
import '../data_sources/local/auth_local_data_source.dart';

class AuthRepositoryImpl extends AuthRepository{
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({required this.remoteDataSource,required this.localDataSource});
  @override
  Future<Either<Failure, AuthEntity>> register(AuthParam param)async {
    try{
      final response = await remoteDataSource.register(param);
      try{
         await localDataSource.saveToken(response.data!.token);
        await localDataSource.saveUserID(response.data!.user!.id);
        await localDataSource.saveRole(response.data!.user!.role);
        log('${localDataSource.getToken()}');
      }on LocalStoreException{
        return Left(LocalStoreFailure());
      }
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

  @override
  Future<Either<Failure, AuthEntity>> login(AuthParam param)async {
    try{
      final response = await remoteDataSource.login(param);
      try{
         await localDataSource.saveToken(response.data!.token);
         await localDataSource.saveUserID(response.data!.user!.id);
         await localDataSource.saveRole(response.data!.user!.role);


         log(localDataSource.getToken().toString());
      }on LocalStoreException{
        return Left(LocalStoreFailure());
      }
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }

  }

  @override
  Future<Either<Failure, Unit>> logout()async {
    try{
      final response = await remoteDataSource.logout();
      try{
        await localDataSource.deleteToken();
      }on LocalStoreException{
        return Left(LocalStoreFailure());
      }
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> refresh() async{
    try{
      final response = await remoteDataSource.refresh();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }
  }

}