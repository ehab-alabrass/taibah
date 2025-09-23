part of 'get_questions_bloc.dart';

@immutable
abstract class GetQuestionsState {}

class GetQuestionsInitial extends GetQuestionsState {}

class GetQuestionsSuccess extends GetQuestionsState {
  final QuestionsEntity entity;

  GetQuestionsSuccess({required this.entity});
}
class GetQuestionsLoading extends GetQuestionsState {}
class GetQuestionsFailed extends GetQuestionsState {
  final String message;

  GetQuestionsFailed({required this.message});
}