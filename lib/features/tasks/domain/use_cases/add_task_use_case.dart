import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/task_param.dart';
import 'package:taibah/features/tasks/domain/repositories/task_repository.dart';

class AddTaskUseCase{
  final TaskRepository repository;

  AddTaskUseCase({required this.repository});

  Future<Either<Failure,Unit>> call(TaskParam param) async =>await repository.addTask(param);
}