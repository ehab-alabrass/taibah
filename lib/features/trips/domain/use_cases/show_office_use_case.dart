import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/repositories/office_repository.dart';

import '../entities/office_entity.dart';

class ShowOfficeUseCase{
  final OfficeRepository repository;

  ShowOfficeUseCase({required this.repository});
  Future<Either<Failure,OfficeEntity>> call(int id)async=>await repository.showOffice(id);
}