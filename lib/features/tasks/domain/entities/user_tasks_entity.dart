


class UserTasksEntity {
  String? message;
  bool? status;
  List<TaskEntity>? tasks;

  UserTasksEntity({
    this.message,
    this.status,
    this.tasks,
  });




}

class TaskEntity {
  int? id;
  int? guideId;
  DateTime? endDate;
  String? content;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<StatusEntity>? status;

  TaskEntity({
    this.id,
    this.guideId,
    this.endDate,
    this.content,
    this.createdAt,
    this.updatedAt,
    this.status,
  });




}

class StatusEntity {
  int? id;
  int? userId;
  int? taskId;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;

  StatusEntity({
    this.id,
    this.userId,
    this.taskId,
    this.status,
    this.createdAt,
    this.updatedAt,
  });



}
