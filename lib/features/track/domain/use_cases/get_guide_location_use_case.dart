import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/track/domain/entities/guide_location_entity.dart';
import 'package:taibah/features/track/domain/repositories/location_repository.dart';

class GetGuideLocationUseCase {
  final LocationRepository repository;

  GetGuideLocationUseCase({required this.repository});

  Future<Either<Failure,GuideLocationEntity>>call()async =>await repository.getGuideLocation();
}