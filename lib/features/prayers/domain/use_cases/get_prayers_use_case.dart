import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/prayers/domain/entities/prayers_entity.dart';
import 'package:taibah/features/prayers/domain/repositories/prayer_repository.dart';

class GetPrayersUseCase{
  final PrayerRepository repository;

  GetPrayersUseCase({required this.repository});
  Future<Either<Failure,PrayersEntity>> call()async =>await repository.getPrayers();
}