import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/guide_trip_entity.dart';
import 'package:taibah/features/trips/domain/repositories/trips_repository.dart';

class ShowGuideTripUseCase{
  final TripsRepository repository;

  ShowGuideTripUseCase({required this.repository});
  Future<Either<Failure,TripGuideEntity>> call()async=>await repository.showGuideTrip();
}