// To parse this JSON data, do
//
//     final guideTripInformationModel = guideTripInformationModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/guide_trip_entity.dart';

TripGuideModel guideTripInformationModelFromJson(String str) => TripGuideModel.fromJson(json.decode(str));


class TripGuideModel extends TripGuideEntity {
  String? message;
  bool? status;
  TripInformationEntity? trip;

  TripGuideModel({
    this.message,
    this.status,
    this.trip,
  });

  factory TripGuideModel.fromJson(Map<String, dynamic> json) => TripGuideModel(
    message: json["message"],
    status: json["status"],
    trip: json["trip"] == null ? null : TripInformation.fromJson(json["trip"]),
  );


}

class TripInformation extends TripInformationEntity {
  int? id;
  int? officeId;
  String? type;
  String? regimentName;
  int? daysNumMakkah;
  int? daysNumMadinah;
  String? price;
  DateTime? startDate;
  DateTime? endDate;
  int? capacity;
  int? rest;
  int? isActive;
  int? isOpen;
  int? isStart;
  int? transportId;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripInformation({
    this.id,
    this.officeId,
    this.type,
    this.regimentName,
    this.daysNumMakkah,
    this.daysNumMadinah,
    this.price,
    this.startDate,
    this.endDate,
    this.capacity,
    this.rest,
    this.isActive,
    this.isOpen,
    this.isStart,
    this.transportId,
    this.createdAt,
    this.updatedAt,
  });

  factory TripInformation.fromJson(Map<String, dynamic> json) => TripInformation(
    id: json["id"],
    officeId: json["office_id"],
    type: json["type"],
    regimentName: json["regiment_name"],
    daysNumMakkah: json["days_num_makkah"],
    daysNumMadinah: json["days_num_madinah"],
    price: json["price"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    capacity: json["capacity"],
    rest: json["rest"],
    isActive: json["is_active"],
    isOpen: json["is_open"],
    isStart: json["is_start"],
    transportId: json["transport_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
