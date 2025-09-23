import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/offices_entity.dart';

import '../entities/office_entity.dart';

abstract class OfficeRepository{
  Future<Either<Failure,OfficesEntity>> getOffices();
  Future<Either<Failure,OfficeEntity>> showOffice(int id);

}