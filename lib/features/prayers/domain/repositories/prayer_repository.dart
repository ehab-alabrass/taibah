import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/prayers/domain/entities/prayers_entity.dart';

abstract class PrayerRepository{
  Future<Either<Failure,PrayersEntity>> getPrayers();
}