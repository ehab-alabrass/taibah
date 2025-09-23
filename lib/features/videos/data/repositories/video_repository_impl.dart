import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/videos/data/data_sources/remote/videos_remote_data_source.dart';
import 'package:taibah/features/videos/domain/entities/video_entity.dart';
import 'package:taibah/features/videos/domain/entities/videos_entity.dart';
import 'package:taibah/features/videos/domain/repositories/video_repository.dart';

class VideoRepositoryImpl extends VideoRepository{
  final VideosRemoteDataSource remoteDataSource;

  VideoRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, VideosEntity>> getVideos() async{
    try{
      final response = await remoteDataSource.getVideos();
      log('repository of get videos : $response');
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on InternetException {
      return Left(InternetFailure());
    }
  }



}