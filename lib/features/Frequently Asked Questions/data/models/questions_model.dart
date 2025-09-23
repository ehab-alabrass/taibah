

import 'dart:convert';

import 'package:taibah/features/Frequently%20Asked%20Questions/domain/entities/questions_entity.dart';

QuestionsModel questionsModelFromJson(String str) => QuestionsModel.fromJson(json.decode(str));


class QuestionsModel extends QuestionsEntity{
  String? message;
  bool? status;
  List<OneQuestionEntity>? data;

  QuestionsModel({
    this.message,
    this.status,
    this.data,
  });

  factory QuestionsModel.fromJson(Map<String, dynamic> json) => QuestionsModel(
    message: json["message"],
    status: json["status"],
    data: json["data"] == null ? [] : List<OneQuestionModel>.from(json["data"]!.map((x) => OneQuestionModel.fromJson(x))),
  );


}

class OneQuestionModel extends OneQuestionEntity{
  int? id;
  String? question;
  String? answer;
  dynamic createdAt;
  dynamic updatedAt;

  OneQuestionModel({
    this.id,
    this.question,
    this.answer,
    this.createdAt,
    this.updatedAt,
  });

  factory OneQuestionModel.fromJson(Map<String, dynamic> json) => OneQuestionModel(
    id: json["id"],
    question: json["question"],
    answer: json["answer"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}
