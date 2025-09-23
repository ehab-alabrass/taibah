import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/trips/domain/entities/show_request_entity.dart';
import 'package:taibah/features/trips/domain/repositories/request_repository.dart';

class ShowRequestUseCase{
  final RequestRepository repository;

  ShowRequestUseCase({required this.repository});

  Future<Either<Failure,ShowRequestEntity>> call()async => await repository.showRequest();
}