// To parse this JSON data, do
//
//     final tripEntity = tripEntityFromJson(jsonString);

import 'dart:convert';



class TripEntity {
  bool? success;
  String? message;
  TripDataEntity? data;

  TripEntity({
    this.success,
    this.message,
    this.data,
  });




}

class TripDataEntity {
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

  TripDataEntity({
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



}

class TripOfficeEntityData {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripOfficeEntityData({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });




}
