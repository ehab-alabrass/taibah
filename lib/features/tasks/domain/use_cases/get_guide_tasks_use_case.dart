import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/tasks/domain/entities/guide_tasks_entity.dart';
import 'package:taibah/features/tasks/domain/repositories/task_repository.dart';

class GetGuideTasksUseCase{
  final TaskRepository repository;

  GetGuideTasksUseCase({required this.repository});

  Future<Either<Failure,GuideTasksEntity>> call()async=>await repository.getGuideTasks();
}