

import 'dart:convert';

import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';

ChatRoomModel chatRoomModelFromJson(String str) => ChatRoomModel.fromJson(json.decode(str));


class ChatRoomModel extends ChatRoomEntity {
  String? message;
  ChatRoomDetailsEntity? chatRoomDetails;

  ChatRoomModel({
    this.message,
    this.chatRoomDetails,
  });

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) => ChatRoomModel(
    message: json["message"],
    chatRoomDetails: json["chat_room_details"] == null ? null : ChatRoomDetails.fromJson(json["chat_room_details"]),
  );


}

class ChatRoomDetails extends ChatRoomDetailsEntity{
  int? id;
  String? name;
  String? adminName;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<MessageEntity>? messages;

  ChatRoomDetails({
    this.id,
    this.name,
    this.adminName,
    this.createdAt,
    this.updatedAt,
    this.messages,
  });

  factory ChatRoomDetails.fromJson(Map<String, dynamic> json) => ChatRoomDetails(
    id: json["id"],
    name: json["name"],
    adminName: json["admin_name"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    messages: json["messages"] == null ? [] : List<Message>.from(json["messages"]!.map((x) => Message.fromJson(x))),
  );


}

class Message extends MessageEntity{
  int? id;
  String? sender;
  String? content;
  int? userId;
  int? roomId;
  DateTime? createdAt;
  DateTime? updatedAt;

  Message({
    this.id,
    this.sender,
    this.content,
    this.userId,
    this.roomId,
    this.createdAt,
    this.updatedAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json["id"],
    sender: json["sender"],
    content: json["content"],
    userId: json["user_id"],
    roomId: json["room_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
