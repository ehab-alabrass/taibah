// To parse this JSON data, do
//
//     final tripsModel = tripsModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/trips_entity.dart';

TripsModel tripsModelFromJson(String str) => TripsModel.fromJson(json.decode(str));


class TripsModel extends TripsEntity {
  bool? success;
  String? message;
  List<OneTripEntity>? data;

  TripsModel({
    this.success,
    this.message,
    this.data,
  });

  factory TripsModel.fromJson(Map<String, dynamic> json) => TripsModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? [] : List<OneTripModel>.from(json["data"]!.map((x) => OneTripModel.fromJson(x))),
  );


}

class OneTripModel extends OneTripEntity {
  int? id;
  int? officeId;
  String? type;
  String? regimentName;
  int? daysNumMakkah;
  int? daysNumMadinah;
  String? price;
  DateTime? startDate;
  DateTime? endDate;
  int? isActive;
  int? numOfReservations;
  int? enrollNum;
  int? tripCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  TripOfficeEntity? office;

  OneTripModel({
    this.id,
    this.officeId,
    this.type,
    this.regimentName,
    this.daysNumMakkah,
    this.daysNumMadinah,
    this.price,
    this.startDate,
    this.endDate,
    this.isActive,
    this.numOfReservations,
    this.enrollNum,
    this.tripCode,
    this.createdAt,
    this.updatedAt,
    this.office,
  });

  factory OneTripModel.fromJson(Map<String, dynamic> json) => OneTripModel(
    id: json["id"],
    officeId: json["office_id"],
    type: json["type"],
    regimentName: json["regiment_name"],
    daysNumMakkah: json["days_num_makkah"],
    daysNumMadinah: json["days_num_madinah"],
    price: json["price"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    isActive: json["is_active"],
    numOfReservations: json["numOfReservations"],
    enrollNum: json["enrollNum"],
    tripCode: json["trip_code"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    office: json["office"] == null ? null : TripOfficeModel.fromJson(json["office"]),
  );


}

class TripOfficeModel extends TripOfficeEntity{
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripOfficeModel({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory TripOfficeModel.fromJson(Map<String, dynamic> json) => TripOfficeModel(
    id: json["id"],
    name: json["name"],
    address: json["address"],
    licenseNumber: json["license_number"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
