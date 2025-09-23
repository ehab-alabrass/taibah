import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/params/task_param.dart';
import 'package:taibah/features/tasks/data/data_sources/remote/task_remote_data_source.dart';
import 'package:taibah/features/tasks/domain/entities/guide_tasks_entity.dart';
import 'package:taibah/features/tasks/domain/entities/user_tasks_entity.dart';
import 'package:taibah/features/tasks/domain/repositories/task_repository.dart';

class TaskRepositoryImpl extends TaskRepository{
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, Unit>> addTask(TaskParam param)async {
   try{
     final response = await remoteDataSource.addTask(param);
     return Right(response);
   }on ServerException{
     return Left(ServerFailure());
   }on UnExpectedException{
     return Left(UnExpectedFailure());

   }
  }

  @override
  Future<Either<Failure, Unit>> doneTask(int taskID) async{
    try{
      final response = await remoteDataSource.doneTask(taskID);
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());

    }
  }

  @override
  Future<Either<Failure, GuideTasksEntity>> getGuideTasks()async {
    try{
      final response = await remoteDataSource.getGuideTasks();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());

    }
  }

  @override
  Future<Either<Failure, UserTasksEntity>> getUserTasks() async{
    try{
      final response = await remoteDataSource.getUserTasks();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());

    }
  }

}