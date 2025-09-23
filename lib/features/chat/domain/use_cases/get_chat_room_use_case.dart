import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';
import 'package:taibah/features/chat/domain/repositories/chat_repository.dart';

class GetChatRoomUseCase{
  final ChatRepository repository;

  GetChatRoomUseCase({required this.repository});
  Future<Either<Failure,ChatRoomEntity>> call()async=>await repository.getChatRoom();
}