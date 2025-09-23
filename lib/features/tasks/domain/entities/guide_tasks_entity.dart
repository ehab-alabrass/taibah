


class GuideTasksEntity {
  String? message;
  bool? status;
  List<TaskGuideEntity>? task;

  GuideTasksEntity({
    this.message,
    this.status,
    this.task,
  });



}

class TaskGuideEntity {
  int? id;
  int? guideId;
  DateTime? endDate;
  String? content;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<StatusGuideEntity>? status;

  TaskGuideEntity({
    this.id,
    this.guideId,
    this.endDate,
    this.content,
    this.createdAt,
    this.updatedAt,
    this.status,
  });



}

class StatusGuideEntity {
  int? id;
  int? userId;
  int? taskId;
  int? status;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserGuideTaskEntity? user;

  StatusGuideEntity({
    this.id,
    this.userId,
    this.taskId,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.user,
  });



}

class UserGuideTaskEntity {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  String? phoneNumber;
  String? role;
  dynamic createdAt;
  dynamic updatedAt;

  UserGuideTaskEntity({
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


  String getFullName(){
    String name = '$firstName $lastName';
    return name;
  }




}
