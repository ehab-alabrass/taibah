import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/tasks/domain/repositories/task_repository.dart';

class DoneTaskUseCase{
  final TaskRepository repository;

  DoneTaskUseCase({required this.repository});

  Future<Either<Failure,Unit>> call(int taskID)async =>await repository.doneTask(taskID);
}