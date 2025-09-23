import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/domain/entities/questions_entity.dart';

abstract class QuestionRepository{
  Future<Either<Failure,QuestionsEntity>> getQuestions();
}