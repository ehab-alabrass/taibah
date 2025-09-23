// To parse this JSON data, do
//
//     final officeModel = officeModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/office_entity.dart';

OfficeModel officeModelFromJson(String str) => OfficeModel.fromJson(json.decode(str));


class OfficeModel extends OfficeEntity {
  bool? success;
  OfficeDataEntity? data;
  String? message;

  OfficeModel({
    this.success,
    this.data,
    this.message,
  });

  factory OfficeModel.fromJson(Map<String, dynamic> json) => OfficeModel(
    success: json["success"],
    data: json["data"] == null ? null : OfficeData.fromJson(json["data"]),
    message: json["message"],
  );


}

class OfficeData extends OfficeDataEntity {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  OfficeData({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory OfficeData.fromJson(Map<String, dynamic> json) => OfficeData(
    id: json["id"],
    name: json["name"],
    address: json["address"],
    licenseNumber: json["license_number"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
