import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/params/rating_param.dart';
import '../repositories/trips_repository.dart';

class RateTripUseCase {
  final TripsRepository repository;

  RateTripUseCase({required this.repository});

  Future<Either<Failure,Unit>> call(RatingParam param ,int id)async=>await repository.rateTrip(param, id);
}