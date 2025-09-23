import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/data/data_sources/remote/question_remote_data_source.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/domain/entities/questions_entity.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/domain/repositories/question_repository.dart';

import '../../../../core/errors/exceptions.dart';

class QuestionRepositoryImpl extends QuestionRepository{
  final QuestionRemoteDataSource remoteDataSource;

  QuestionRepositoryImpl({required this.remoteDataSource});
  @override
  Future<Either<Failure, QuestionsEntity>> getQuestions()async {
    try{
      final response = await remoteDataSource.getQuestions();
      return Right(response);
    }on ServerException{
      return Left(ServerFailure());
    }on UnExpectedException{
      return Left(UnExpectedFailure());
    }
  }

}