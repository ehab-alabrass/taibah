// To parse this JSON data, do
//
//     final userTasksModel = userTasksModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/tasks/domain/entities/user_tasks_entity.dart';

UserTasksModel userTasksModelFromJson(String str) => UserTasksModel.fromJson(json.decode(str));


class UserTasksModel extends UserTasksEntity{
  String? message;
  bool? status;
  List<TaskEntity>? tasks;

  UserTasksModel({
    this.message,
    this.status,
    this.tasks,
  });

  factory UserTasksModel.fromJson(Map<String, dynamic> json) => UserTasksModel(
    message: json["message"],
    status: json["status"],
    tasks: json["tasks"] == null ? [] : List<Task>.from(json["tasks"]!.map((x) => Task.fromJson(x))),
  );


}

class Task extends TaskEntity{
  int? id;
  int? guideId;
  DateTime? endDate;
  String? content;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<StatusEntity>? status;

  Task({
    this.id,
    this.guideId,
    this.endDate,
    this.content,
    this.createdAt,
    this.updatedAt,
    this.status,
  });

  factory Task.fromJson(Map<String, dynamic> json) => Task(
    id: json["id"],
    guideId: json["guide_id"],
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    content: json["content"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    status: json["status"] == null ? [] : List<Status>.from(json["status"]!.map((x) => Status.fromJson(x))),
  );


}

class Status extends StatusEntity{
  int? id;
  int? userId;
  int? taskId;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  Status({
    this.id,
    this.userId,
    this.taskId,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
    id: json["id"],
    userId: json["user_id"],
    taskId: json["task_id"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
