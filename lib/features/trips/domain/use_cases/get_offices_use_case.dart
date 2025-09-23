import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/offices_entity.dart';
import 'package:taibah/features/trips/domain/repositories/office_repository.dart';

class GetOfficesUseCase{
  final OfficeRepository repository;

  GetOfficesUseCase({required this.repository});
  Future<Either<Failure,OfficesEntity>> call()async=>await repository.getOffices();
}