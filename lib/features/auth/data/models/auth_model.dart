// To parse this JSON data, do
//
//     final authModel = authModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/auth/domain/entities/auth_entity.dart';



class AuthModel extends AuthEntity {
  bool? success;
  DataEntity? data;
  String? message;

  AuthModel({
    this.success,
    this.data,
    this.message,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    message: json["message"],
  );


}

class Data extends DataEntity {
  UserEntity? user;
  String? token;

  Data({
    this.user,
    this.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    user: json["user"] == null ? null : User.fromJson(json["user"]),
    token: json["token"],
  );


}

class User extends UserEntity{
  String? firstName;
  String? lastName;
  String? email;
  String?role;
  String? phoneNumber;
  DateTime? updatedAt;
  DateTime? createdAt;
  int? id;

  User({
    this.firstName,
    this.lastName,
    this.email,
    this.role,
    this.phoneNumber,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    role: json['role'],
    phoneNumber: json["phone_number"],
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    id: json["id"],
  );


}
