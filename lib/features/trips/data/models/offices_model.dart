// To parse this JSON data, do
//
//     final officesModel = officesModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/offices_entity.dart';
import 'package:taibah/features/trips/domain/entities/one_office_entity.dart';

import 'one_office_model.dart';

OfficesModel officesModelFromJson(String str) => OfficesModel.fromJson(json.decode(str));



class OfficesModel extends OfficesEntity{
  bool? success;
  List<OneOfficeEntity>? data;
  String? message;

  OfficesModel({
    this.success,
    this.data,
    this.message,
  });

  factory OfficesModel.fromJson(Map<String, dynamic> json) => OfficesModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<OneOfficeModel>.from(json["data"]!.map((x) => OneOfficeModel.fromJson(x))),
    message: json["message"],
  );


}


