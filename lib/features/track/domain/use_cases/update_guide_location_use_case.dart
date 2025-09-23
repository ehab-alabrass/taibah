import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/location_param.dart';
import 'package:taibah/features/track/domain/repositories/location_repository.dart';

class UpdateGuideLocationUseCase {
 final LocationRepository repository;

  UpdateGuideLocationUseCase({required this.repository});

  Future<Either<Failure,Unit>>call(LocationParam param)async=>await repository.updateGuideLocation(param);
}