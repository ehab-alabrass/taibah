// To parse this JSON data, do
//
//     final hasRequestModel = hasRequestModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/has_request_entity.dart';

HasRequestModel hasRequestModelFromJson(String str) => HasRequestModel.fromJson(json.decode(str));


class HasRequestModel extends HasRequestEntity{
  int? status;

  HasRequestModel({
    this.status,
  });

  factory HasRequestModel.fromJson(Map<String, dynamic> json) => HasRequestModel(
    status: json["status"],
  );


}
