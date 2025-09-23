import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/contact_param.dart';

abstract class ContactRepository{
Future<Either<Failure,Unit>> storeContact(ContactParam param);
}