import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/guide_trip_entity.dart';
import 'package:taibah/features/trips/domain/entities/show_trip_entity.dart';
import 'package:taibah/features/trips/domain/entities/trips_entity.dart';


import '../../../../core/params/rating_param.dart';


abstract class TripsRepository{
Future<Either<Failure,TripsEntity>> getTrips();
Future<Either<Failure,ShowTripEntity>> showTrip(int id);
Future<Either<Failure,Unit>> rateTrip(RatingParam param ,int id);
Future<Either<Failure,Unit>> rateGuide(RatingParam param ,int id);
Future<Either<Failure,TripGuideEntity>> showGuideTrip();

}