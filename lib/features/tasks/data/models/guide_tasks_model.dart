// To parse this JSON data, do
//
//     final guideTasksModel = guideTasksModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/tasks/domain/entities/guide_tasks_entity.dart';

GuideTasksModel guideTasksModelFromJson(String str) => GuideTasksModel.fromJson(json.decode(str));


class GuideTasksModel extends GuideTasksEntity{
  String? message;
  bool? status;
  List<TaskGuideEntity>? task;

  GuideTasksModel({
    this.message,
    this.status,
    this.task,
  });

  factory GuideTasksModel.fromJson(Map<String, dynamic> json) => GuideTasksModel(
    message: json["message"],
    status: json["status"],
    task: json["task"] == null ? [] : List<TaskGuideModel>.from(json["task"]!.map((x) => TaskGuideModel.fromJson(x))),
  );


}

class TaskGuideModel extends TaskGuideEntity{
  int? id;
  int? guideId;
  DateTime? endDate;
  String? content;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<StatusGuideEntity>? status;

  TaskGuideModel({
    this.id,
    this.guideId,
    this.endDate,
    this.content,
    this.createdAt,
    this.updatedAt,
    this.status,
  });

  factory TaskGuideModel.fromJson(Map<String, dynamic> json) => TaskGuideModel(
    id: json["id"],
    guideId: json["guide_id"],
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    content: json["content"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"] == null ? [] : List<StatusGuideModel>.from(json["status"]!.map((x) => StatusGuideModel.fromJson(x))),
  );

}

class StatusGuideModel extends StatusGuideEntity {
  int? id;
  int? userId;
  int? taskId;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserGuideTaskEntity? user;

  StatusGuideModel({
    this.id,
    this.userId,
    this.taskId,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory StatusGuideModel.fromJson(Map<String, dynamic> json) => StatusGuideModel(
    id: json["id"],
    userId: json["user_id"],
    taskId: json["task_id"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    user: json["user"] == null ? null : UserGuideTaskModel.fromJson(json["user"]),
  );


}

class UserGuideTaskModel extends UserGuideTaskEntity {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  String? phoneNumber;
  String? role;
  dynamic createdAt;
  dynamic updatedAt;

  UserGuideTaskModel({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.emailVerifiedAt,
    this.phoneNumber,
    this.role,
    this.createdAt,
    this.updatedAt,
  });

  factory UserGuideTaskModel.fromJson(Map<String, dynamic> json) => UserGuideTaskModel(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    phoneNumber: json["phone_number"],
    role: json["role"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}
