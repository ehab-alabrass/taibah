import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import '../../../../core/params/task_param.dart';
import '../entities/guide_tasks_entity.dart';
import '../entities/user_tasks_entity.dart';

abstract class TaskRepository{
  Future<Either<Failure,Unit>> addTask(TaskParam param);
  Future<Either<Failure,Unit>> doneTask(int taskID);
  Future<Either<Failure,UserTasksEntity>> getUserTasks();
  Future<Either<Failure,GuideTasksEntity>> getGuideTasks();
}