import 'package:dartz/dartz.dart';
import 'package:taibah/core/params/location_param.dart';
import 'package:taibah/features/track/domain/entities/guide_location_entity.dart';
import 'package:taibah/features/track/domain/entities/users_locations_entity.dart';

import '../../../../core/errors/failures.dart';

abstract class LocationRepository {
  Future<Either<Failure,GuideLocationEntity>> getGuideLocation();
  Future<Either<Failure,UsersLocationsEntity>> getUsersLocations();
  Future<Either<Failure,Unit>> updateUserLocation(LocationParam param);
  Future<Either<Failure,Unit>> updateGuideLocation(LocationParam param);
}