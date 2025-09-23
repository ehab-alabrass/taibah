import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/request_param.dart';
import 'package:taibah/features/trips/domain/entities/has_request_entity.dart';
import 'package:taibah/features/trips/domain/entities/show_request_entity.dart';

abstract class RequestRepository{
  Future<Either<Failure,Unit>> sendRequest(RequestParam param,int tripID,int transportId,int hotelMakkahID,int hotelMadinahID);
  Future<Either<Failure,ShowRequestEntity>> showRequest();
  Future<Either<Failure,HasRequestEntity>> hasRequest();

}