import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/message_param.dart';
import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';

abstract class ChatRepository{
  Future<Either<Failure,ChatRoomEntity>> getChatRoom();
  Future<Either<Failure,Unit>> sendMessage(MessageParam param);
}