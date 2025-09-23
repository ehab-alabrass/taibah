import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/auth_param.dart';
import 'package:taibah/features/auth/domain/entities/auth_entity.dart';
import 'package:taibah/features/auth/domain/repositories/auth_repository.dart';

class LoginUseCase{
  final AuthRepository repository;

  LoginUseCase({required this.repository});

  Future<Either<Failure,AuthEntity>> call(AuthParam param)async =>await repository.login(param);

}