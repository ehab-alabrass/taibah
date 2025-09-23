import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/track/domain/entities/users_locations_entity.dart';
import 'package:taibah/features/track/domain/repositories/location_repository.dart';

class GetUsersLocationsUseCase {
  final LocationRepository repository;

  GetUsersLocationsUseCase({required this.repository});

  Future<Either<Failure,UsersLocationsEntity>>call()async=>await repository.getUsersLocations();
}