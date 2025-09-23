import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/message_param.dart';

import '../repositories/chat_repository.dart';

class SendMessageUseCase{
  final ChatRepository repository;

  SendMessageUseCase({required this.repository});
  Future<Either<Failure,Unit>> call(MessageParam param)async=>await repository.sendMessage(param);
}