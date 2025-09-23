// To parse this JSON data, do
//
//     final isGuideModel = isGuideModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/My%20campaign/domain/entities/is_guide_entity.dart';

IsGuideModel isGuideModelFromJson(String str) => IsGuideModel.fromJson(json.decode(str));


class IsGuideModel extends IsGuideEntity{
  bool? isGuide;

  IsGuideModel({
    this.isGuide,
  });

  factory IsGuideModel.fromJson(Map<String, dynamic> json) =>
      IsGuideModel(
        isGuide: json["isGuide"],
      );

}
