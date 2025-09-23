import 'package:dartz/dartz.dart';
import 'package:taibah/features/auth/domain/entities/auth_entity.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/params/auth_param.dart';

abstract class AuthRepository{
  Future<Either<Failure,AuthEntity>> register(AuthParam param);
  Future<Either<Failure,AuthEntity>> login(AuthParam param);
  Future<Either<Failure,Unit>> logout();
  Future<Either<Failure,Unit>> refresh();


}