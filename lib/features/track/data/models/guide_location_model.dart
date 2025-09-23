

import 'dart:convert';

import 'package:taibah/features/track/domain/entities/guide_location_entity.dart';

GuideLocationModel guideLocationModelFromJson(String str) => GuideLocationModel.fromJson(json.decode(str));


class GuideLocationModel extends GuideLocationEntity{
  String? message;
  GuideLocationDataEntity? data;

  GuideLocationModel({
    this.message,
    this.data,
  });

  factory GuideLocationModel.fromJson(Map<String, dynamic> json) => GuideLocationModel(
    message: json["message"],
    data: json["data"] == null ? null : GuideLocationData.fromJson(json["data"]),
  );


}

class GuideLocationData extends GuideLocationDataEntity{
  int? id;
  int? guideId;
  String? lng;
  String? lat;
  dynamic createdAt;
  dynamic updatedAt;

  GuideLocationData({
    this.id,
    this.guideId,
    this.lng,
    this.lat,
    this.createdAt,
    this.updatedAt,
  });

  factory GuideLocationData.fromJson(Map<String, dynamic> json) => GuideLocationData(
    id: json["id"],
    guideId: json["guide_id"],
    lng: json["lng"],
    lat: json["lat"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}
