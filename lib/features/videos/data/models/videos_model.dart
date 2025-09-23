// To parse this JSON data, do
//
//     final videosModel = videosModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/videos/domain/entities/videos_entity.dart';

VideosModel videosModelFromJson(String str) => VideosModel.fromJson(json.decode(str));


class VideosModel extends VideosEntity{
  bool? success;
  List<VideosInformationEntity>? videosEducational;
  List<VideosInformationEntity>? videosDocumentary;

  VideosModel({
    this.success,
    this.videosEducational,
    this.videosDocumentary,
  });

  factory VideosModel.fromJson(Map<String, dynamic> json) => VideosModel(
    success: json["success"],
    videosEducational: json["videos_educational"] == null ? [] : List<Videos>.from(json["videos_educational"]!.map((x) => Videos.fromJson(x))),
    videosDocumentary: json["videos_documentary"] == null ? [] : List<Videos>.from(json["videos_documentary"]!.map((x) => Videos.fromJson(x))),
  );


}

class Videos extends VideosInformationEntity {
  int? id;
  String? title;
  String? description;
  String? videoPath;
  String? category;
  dynamic createdAt;
  dynamic updatedAt;

  Videos({
    this.id,
    this.title,
    this.description,
    this.videoPath,
    this.category,
    this.createdAt,
    this.updatedAt,
  });

  factory Videos.fromJson(Map<String, dynamic> json) => Videos(
    id: json["id"],
    title: json["title"],
    description: json["description"]!,
    videoPath: json["video_path"],
    category: json["category"]!,
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}


