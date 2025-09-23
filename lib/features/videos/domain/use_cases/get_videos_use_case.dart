import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/videos/domain/entities/videos_entity.dart';
import 'package:taibah/features/videos/domain/repositories/video_repository.dart';

class GetVideosUseCase{
  final VideoRepository repository;

  GetVideosUseCase({required this.repository});
  Future<Either<Failure,VideosEntity>> call()async=>await repository.getVideos();
}