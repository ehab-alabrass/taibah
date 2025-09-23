import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/contact_param.dart';
import 'package:taibah/features/contact/domain/repositories/contact_repository.dart';

class SendContactUseCase {
  final ContactRepository repository;

  SendContactUseCase({required this.repository});

  Future<Either<Failure,Unit>> call(ContactParam param)async =>await repository.storeContact(param);
}