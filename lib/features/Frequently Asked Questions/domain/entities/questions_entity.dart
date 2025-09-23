




class QuestionsEntity {
  String? message;
  bool? status;
  List<OneQuestionEntity>? data;

  QuestionsEntity({
    this.message,
    this.status,
    this.data,
  });



}

class OneQuestionEntity {
  int? id;
  String? question;
  String? answer;
  dynamic createdAt;
  dynamic updatedAt;

  OneQuestionEntity({
    this.id,
    this.question,
    this.answer,
    this.createdAt,
    this.updatedAt,
  });



}
