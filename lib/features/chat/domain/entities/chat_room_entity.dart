


class ChatRoomEntity {
  String? message;
  ChatRoomDetailsEntity? chatRoomDetails;

  ChatRoomEntity({
    this.message,
    this.chatRoomDetails,
  });




}

class ChatRoomDetailsEntity {
  int? id;
  String? name;
  String? adminName;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<MessageEntity>? messages;

  ChatRoomDetailsEntity({
    this.id,
    this.name,
    this.adminName,
    this.createdAt,
    this.updatedAt,
    this.messages,
  });




}

class MessageEntity {
  int? id;
  String? sender;
  String? content;
  int? userId;
  int? roomId;
  DateTime? createdAt;
  DateTime? updatedAt;

  MessageEntity({
    this.id,
    this.sender,
    this.content,
    this.userId,
    this.roomId,
    this.createdAt,
    this.updatedAt,
  });

String getMessageHistory(){
  String string = '${createdAt!.year}-${createdAt!.month}-${createdAt!.day} ${createdAt!.hour}:${createdAt!.minute}';
  return string;
}


}
