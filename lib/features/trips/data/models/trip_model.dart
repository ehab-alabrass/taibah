// To parse this JSON data, do
//
//     final tripModel = tripModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/trip_entity.dart';

TripModel tripModelFromJson(String str) => TripModel.fromJson(json.decode(str));


class TripModel extends TripEntity {
  bool? success;
  String? message;
  TripDataEntity? data;

  TripModel({
    this.success,
    this.message,
    this.data,
  });

  factory TripModel.fromJson(Map<String, dynamic> json) => TripModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : TripDataModel.fromJson(json["data"]),
  );


}

class TripDataModel extends TripDataEntity {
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
  TripOfficeEntityData? office;

  TripDataModel({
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

  factory TripDataModel.fromJson(Map<String, dynamic> json) => TripDataModel(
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
    office: json["office"] == null ? null : TripOffice.fromJson(json["office"]),
  );


}

class TripOffice extends TripOfficeEntityData {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripOffice({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory TripOffice.fromJson(Map<String, dynamic> json) => TripOffice(
    id: json["id"],
    name: json["name"],
    address: json["address"],
    licenseNumber: json["license_number"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
