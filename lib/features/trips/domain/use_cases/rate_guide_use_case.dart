import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/repositories/trips_repository.dart';

import '../../../../core/params/rating_param.dart';

class RateGuideUseCase {
  final TripsRepository repository;

  RateGuideUseCase({required this.repository});

  Future<Either<Failure,Unit>> call(RatingParam param ,int id)async=>await repository.rateGuide(param, id);
}