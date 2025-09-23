import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/data/models/trip_model.dart';
import 'package:taibah/features/trips/domain/entities/show_trip_entity.dart';
import 'package:taibah/features/trips/domain/entities/trip_entity.dart';
import 'package:taibah/features/trips/domain/repositories/trips_repository.dart';

class ShowTripUseCase {
  final TripsRepository repository;

  ShowTripUseCase({required this.repository});
Future<Either<Failure,ShowTripEntity>> call(int id)async=>await repository.showTrip(id);
}