// To parse this JSON data, do
//
//     final showRequestModel = showRequestModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/show_request_entity.dart';

ShowRequestModel showRequestModelFromJson(String str) => ShowRequestModel.fromJson(json.decode(str));


class ShowRequestModel extends ShowRequestEntity{
  String? message;
  bool? status;
  RequestInformationEntity? request;
  TripRequestEntity? trip;

  ShowRequestModel({
    this.message,
    this.status,
    this.request,
    this.trip,
  });

  factory ShowRequestModel.fromJson(Map<String, dynamic> json) => ShowRequestModel(
    message: json["message"],
    status: json["status"],
    request: json["request"] == null ? null : RequestInformationModel.fromJson(json["request"]),
    trip: json["trip"] == null ? null : TripRequestModel.fromJson(json["trip"]),
  );


}

class RequestInformationModel extends RequestInformationEntity {
  int? id;
  int? tripId;
  int? userId;
  int? hotelMadinahId;
  int? hotelMakkahId;
  int? transportId;
  int? roomMakkahId;
  int? roomMadinahId;
  int? transportSeatId;
  int? pilgrimId;
  String? totalCost;
  int? isPaid;
  String? isAccept;
  String? refuseReason;
  DateTime? createdAt;
  DateTime? updatedAt;

  RequestInformationModel({
    this.id,
    this.tripId,
    this.userId,
    this.hotelMadinahId,
    this.hotelMakkahId,
    this.transportId,
    this.roomMakkahId,
    this.roomMadinahId,
    this.transportSeatId,
    this.pilgrimId,
    this.totalCost,
    this.isPaid,
    this.isAccept,
    this.refuseReason,
    this.createdAt,
    this.updatedAt,
  });

  factory RequestInformationModel.fromJson(Map<String, dynamic> json) => RequestInformationModel(
    id: json["id"],
    tripId: json["trip_id"],
    userId: json["user_id"],
    hotelMadinahId: json["hotel_madinah_id"],
    hotelMakkahId: json["hotel_makkah_id"],
    transportId: json["transport_id"],
    roomMakkahId: json["room_makkah_id"],
    roomMadinahId: json["room_madinah_id"],
    transportSeatId: json["transport_seat_id"],
    pilgrimId: json["pilgrim_id"],
    totalCost: json["total_cost"],
    isPaid: json["is_paid"],
    isAccept: json["is_accept"],
    refuseReason: json["refuse_reason"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

}

class TripRequestModel extends TripRequestEntity{
  int? id;
  int? officeId;
  String? type;
  String? regimentName;
  int? daysNumMakkah;
  int? daysNumMadinah;
  String? price;
  DateTime? startDate;
  DateTime? endDate;
  int? transportId;
  int? capacity;
  int? rest;
  int? isActive;
  int? isOpen;
  int? isStart;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripRequestModel({
    this.id,
    this.officeId,
    this.type,
    this.regimentName,
    this.daysNumMakkah,
    this.daysNumMadinah,
    this.price,
    this.startDate,
    this.endDate,
    this.transportId,
    this.capacity,
    this.rest,
    this.isActive,
    this.isOpen,
    this.isStart,
    this.createdAt,
    this.updatedAt,
  });

  factory TripRequestModel.fromJson(Map<String, dynamic> json) => TripRequestModel(
    id: json["id"],
    officeId: json["office_id"],
    type: json["type"],
    regimentName: json["regiment_name"],
    daysNumMakkah: json["days_num_makkah"],
    daysNumMadinah: json["days_num_madinah"],
    price: json["price"],
    startDate: json["start_date"] == null ? null : DateTime.parse(json["start_date"]),
    endDate: json["end_date"] == null ? null : DateTime.parse(json["end_date"]),
    transportId: json["transport_id"],
    capacity: json["capacity"],
    rest: json["rest"],
    isActive: json["is_active"],
    isOpen: json["is_open"],
    isStart: json["is_start"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

}
