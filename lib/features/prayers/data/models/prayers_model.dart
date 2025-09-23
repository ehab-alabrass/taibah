

import 'dart:convert';

import 'package:taibah/features/prayers/domain/entities/prayers_entity.dart';

PrayersModel prayersModelFromJson(String str) => PrayersModel.fromJson(json.decode(str));


class PrayersModel extends PrayersEntity{
  bool? success;
  String? message;
  List<OnePrayerEntity>? data;

  PrayersModel({
    this.success,
    this.message,
    this.data,
  });

  factory PrayersModel.fromJson(Map<String, dynamic> json) => PrayersModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<OnePrayerModel>.from(json["data"]!.map((x) => OnePrayerModel.fromJson(x))),
  );


}

class OnePrayerModel extends OnePrayerEntity{
  int? id;
  String? title;
  String? content;
  dynamic createdAt;
  dynamic updatedAt;

  OnePrayerModel({
    this.id,
    this.title,
    this.content,
    this.createdAt,
    this.updatedAt,
  });

  factory OnePrayerModel.fromJson(Map<String, dynamic> json) => OnePrayerModel(
    id: json["id"],
    title: json["title"],
    content: json["content"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );

}
