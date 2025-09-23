import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/request_param.dart';
import 'package:taibah/features/trips/domain/repositories/request_repository.dart';

class SendRequestUseCase{
  final RequestRepository repository;

  SendRequestUseCase({required this.repository});

Future<Either<Failure,Unit>> call(RequestParam param ,int tripID,int transportId,int hotelMakkahID,int hotelMadinahID
    )async => await repository.sendRequest(param, tripID,transportId,hotelMakkahID,hotelMadinahID);
}