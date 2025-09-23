import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/tasks/domain/entities/user_tasks_entity.dart';
import 'package:taibah/features/tasks/domain/repositories/task_repository.dart';

class GetUserTasksUseCase{
  final TaskRepository repository;

  GetUserTasksUseCase({required this.repository});

  Future<Either<Failure,UserTasksEntity>> call()async =>await repository.getUserTasks();
}