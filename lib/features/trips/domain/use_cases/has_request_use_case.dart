import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/has_request_entity.dart';
import 'package:taibah/features/trips/domain/repositories/request_repository.dart';

class HasRequestUseCase{
  final RequestRepository repository;

  HasRequestUseCase({required this.repository});

  Future<Either<Failure,HasRequestEntity>> call()async=>await repository.hasRequest();
}