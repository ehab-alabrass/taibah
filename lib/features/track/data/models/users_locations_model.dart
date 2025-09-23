// To parse this JSON data, do
//
//     final usersLocationsModel = usersLocationsModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/track/domain/entities/users_locations_entity.dart';

UsersLocationsModel usersLocationsModelFromJson(String str) => UsersLocationsModel.fromJson(json.decode(str));


class UsersLocationsModel extends UsersLocationsEntity{
  String? message;
  List<OneUserLocationEntity>? data;

  UsersLocationsModel({
    this.message,
    this.data,
  });

  factory UsersLocationsModel.fromJson(Map<String, dynamic> json) => UsersLocationsModel(
    message: json["message"],
    data: json["data"] == null ? [] : List<OneUserLocationModel>.from(json["data"]!.map((x) => OneUserLocationModel.fromJson(x))),
  );


}

class OneUserLocationModel extends OneUserLocationEntity{
  int? id;
  int? groupId;
  int? userId;
  String? userName;
  String? lng;
  String? lat;
  dynamic createdAt;
  dynamic updatedAt;

  OneUserLocationModel({
    this.id,
    this.groupId,
    this.userId,
    this.userName,
    this.lng,
    this.lat,
    this.createdAt,
    this.updatedAt,
  });

  factory OneUserLocationModel.fromJson(Map<String, dynamic> json) => OneUserLocationModel(
    id: json["id"],
    groupId: json["group_id"],
    userId: json["user_id"],
    userName: json["user_name"],
    lng: json["lng"],
    lat: json["lat"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}
