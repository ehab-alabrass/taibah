import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

class RefreshUseCase{
  final AuthRepository repository;

  RefreshUseCase({required this.repository});

  Future<Either<Failure,Unit>> call()async =>await repository.refresh();

}