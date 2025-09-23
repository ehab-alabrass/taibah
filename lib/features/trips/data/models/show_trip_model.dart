// To parse this JSON data, do
//
//     final showTripModel = showTripModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/trips/domain/entities/show_trip_entity.dart';

ShowTripModel showTripModelFromJson(String str) => ShowTripModel.fromJson(json.decode(str));


class ShowTripModel extends ShowTripEntity {
  String? message;
  bool? status;
  TripInformationEntity? trip;

  ShowTripModel({
    this.message,
    this.status,
    this.trip,
  });

  factory ShowTripModel.fromJson(Map<String, dynamic> json) => ShowTripModel(
    message: json["message"],
    status: json["status"],
    trip: json["trip"] == null ? null : TripInformationModel.fromJson(json["trip"]),
  );


}

class TripInformationModel extends TripInformationEntity {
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
  TransportTripEntity? transport;
  List<HotelTripEntity>? hotels;
  CampaignTripEntity? campaign;
  OfficeTripEntity? office;

  TripInformationModel({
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
    this.transport,
    this.hotels,
    this.campaign,
    this.office,
  });

  factory TripInformationModel.fromJson(Map<String, dynamic> json) => TripInformationModel(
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
    transport: json["transport"] == null ? null : TransportTripModel.fromJson(json["transport"]),
    hotels: json["hotels"] == null ? [] : List<HotelTripModel>.from(json["hotels"]!.map((x) => HotelTripModel.fromJson(x))),
    campaign: json["campaign"] == null ? null : CampaignTripModel.fromJson(json["campaign"]),
    office: json["office"] == null ? null : OfficeTripModel.fromJson(json["office"]),
  );


}

class CampaignTripModel extends CampaignTripEntity{
  int? id;
  int? guideId;
  int? tripId;
  DateTime? createdAt;
  DateTime? updatedAt;
  GuideTripEntity? guide;

  CampaignTripModel({
    this.id,
    this.guideId,
    this.tripId,
    this.createdAt,
    this.updatedAt,
    this.guide,
  });

  factory CampaignTripModel.fromJson(Map<String, dynamic> json) => CampaignTripModel(
    id: json["id"],
    guideId: json["guide_id"],
    tripId: json["trip_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    guide: json["guide"] == null ? null : GuideTripModel.fromJson(json["guide"]),
  );


}

class GuideTripModel extends GuideTripEntity {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  String? phoneNumber;
  String? role;
  dynamic createdAt;
  dynamic updatedAt;

  GuideTripModel({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.emailVerifiedAt,
    this.phoneNumber,
    this.role,
    this.createdAt,
    this.updatedAt,
  });

  factory GuideTripModel.fromJson(Map<String, dynamic> json) => GuideTripModel(
    id: json["id"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    emailVerifiedAt: json["email_verified_at"],
    phoneNumber: json["phone_number"],
    role: json["role"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}

class HotelTripModel extends HotelTripEntity {
  int? id;
  int? officeId;
  String? hotelName;
  String? rate;
  String? address;
  dynamic createdAt;
  dynamic updatedAt;
  PivotTripEntity? pivot;
  List<RoomTripEntity>? rooms;

  HotelTripModel({
    this.id,
    this.officeId,
    this.hotelName,
    this.rate,
    this.address,
    this.createdAt,
    this.updatedAt,
    this.pivot,
    this.rooms,
  });

  factory HotelTripModel.fromJson(Map<String, dynamic> json) => HotelTripModel(
    id: json["id"],
    officeId: json["office_id"],
    hotelName: json["hotel_name"],
    rate: json["rate"],
    address: json["address"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    pivot: json["pivot"] == null ? null : PivotTripModel.fromJson(json["pivot"]),
    rooms: json["rooms"] == null ? [] : List<RoomTripModel>.from(json["rooms"]!.map((x) => RoomTripModel.fromJson(x))),
  );


}

class PivotTripModel extends PivotTripEntity {
  int? tripId;
  int? hotelId;

  PivotTripModel({
    this.tripId,
    this.hotelId,
  });

  factory PivotTripModel.fromJson(Map<String, dynamic> json) => PivotTripModel(
    tripId: json["trip_id"],
    hotelId: json["hotel_id"],
  );


}

class RoomTripModel extends RoomTripEntity {
  int? id;
  int? hotelId;
  String? roomType;
  String? price;
  dynamic createdAt;
  dynamic updatedAt;

  RoomTripModel({
    this.id,
    this.hotelId,
    this.roomType,
    this.price,
    this.createdAt,
    this.updatedAt,
  });

  factory RoomTripModel.fromJson(Map<String, dynamic> json) => RoomTripModel(
    id: json["id"],
    hotelId: json["hotel_id"],
    roomType: json["room_type"],
    price: json["price"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
  );


}

class OfficeTripModel extends OfficeTripEntity {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  OfficeTripModel({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory OfficeTripModel.fromJson(Map<String, dynamic> json) => OfficeTripModel(
    id: json["id"],
    name: json["name"],
    address: json["address"],
    licenseNumber: json["license_number"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}

class TransportTripModel extends TransportTripEntity {
  int? id;
  int? officeId;
  String? companyName;
  String? description;
  String? transportType;
  int? costForOnePassenger;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<TransportTripEntitySeat>? transportSeats;

  TransportTripModel({
    this.id,
    this.officeId,
    this.companyName,
    this.description,
    this.transportType,
    this.costForOnePassenger,
    this.createdAt,
    this.updatedAt,
    this.transportSeats,
  });

  factory TransportTripModel.fromJson(Map<String, dynamic> json) => TransportTripModel(
    id: json["id"],
    officeId: json["office_id"],
    companyName: json["company_name"],
    description: json["description"],
    transportType: json["transport_type"],
    costForOnePassenger: json["cost_for_one_passenger"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    transportSeats: json["transport_seats"] == null ? [] : List<TransportTripModelSeat>.from(json["transport_seats"]!.map((x) => TransportTripModelSeat.fromJson(x))),
  );


}

class TransportTripModelSeat extends TransportTripEntitySeat {
  int? id;
  int? transportId;
  String? seat;
  String? price;
  DateTime? createdAt;
  DateTime? updatedAt;

  TransportTripModelSeat({
    this.id,
    this.transportId,
    this.seat,
    this.price,
    this.createdAt,
    this.updatedAt,
  });

  factory TransportTripModelSeat.fromJson(Map<String, dynamic> json) => TransportTripModelSeat(
    id: json["id"],
    transportId: json["transport_id"],
    seat: json["seat"],
    price: json["price"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );


}
