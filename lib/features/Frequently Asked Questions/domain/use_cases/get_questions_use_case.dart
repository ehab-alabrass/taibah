import 'package:dartz/dartz.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/domain/entities/questions_entity.dart';
import 'package:taibah/features/Frequently%20Asked%20Questions/domain/repositories/question_repository.dart';

class GetQuestionsUseCase{
  final QuestionRepository repository;

  GetQuestionsUseCase({required this.repository});
Future<Either<Failure,QuestionsEntity>> call()async =>await repository.getQuestions();
}