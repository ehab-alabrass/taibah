part of 'get_chat_room_bloc.dart';

@immutable
abstract class GetChatRoomState {}

class GetChatRoomInitial extends GetChatRoomState {}

class GetChatRoomLoading extends GetChatRoomState {}

class GetChatRoomSuccess extends GetChatRoomState {
  final ChatRoomEntity entity;

  GetChatRoomSuccess({required this.entity});
}

class GetChatRoomFailed extends GetChatRoomState {
  final String message;

  GetChatRoomFailed({required this.message});
}

