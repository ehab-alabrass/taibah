import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/videos/domain/entities/videos_entity.dart';

import '../entities/video_entity.dart';

abstract class VideoRepository{
  Future<Either<Failure,VideosEntity>> getVideos();


}