import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/trips_entity.dart';
import 'package:taibah/features/trips/domain/repositories/trips_repository.dart';

class GetTripsUseCase{
  final TripsRepository repository;
  GetTripsUseCase({required this.repository});

Future<Either<Failure,TripsEntity>> call ()async=>await repository.getTrips();
}