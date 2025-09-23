// To parse this JSON data, do
//
//     final guideCampaignModel = guideCampaignModelFromJson(jsonString);

import 'dart:convert';

import 'package:taibah/features/My%20campaign/domain/entities/guide_campaign_entity.dart';

GuideCampaignModel guideCampaignModelFromJson(String str) => GuideCampaignModel.fromJson(json.decode(str));


class GuideCampaignModel extends GuideCampaignEntity  {
  String? message;
  GuideCampaignDataEntity? data;

  GuideCampaignModel({
    this.message,
    this.data,
  });

  factory GuideCampaignModel.fromJson(Map<String, dynamic> json) => GuideCampaignModel(
    message: json["message"],
    data: json["data"] == null ? null : GuideCampaignDataModel.fromJson(json["data"]),
  );


}

class GuideCampaignDataModel extends GuideCampaignDataEntity {
  int? id;
  int? guideId;
  int? tripId;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<MemberCampaignEntity>? members;

  GuideCampaignDataModel({
    this.id,
    this.guideId,
    this.tripId,
    this.createdAt,
    this.updatedAt,
    this.members,
  });

  factory GuideCampaignDataModel.fromJson(Map<String, dynamic> json) => GuideCampaignDataModel(
    id: json["id"],
    guideId: json["guide_id"],
    tripId: json["trip_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    members: json["members"] == null ? [] : List<MemberCampaignModel>.from(json["members"]!.map((x) => MemberCampaignModel.fromJson(x))),
  );


}

class MemberCampaignModel extends MemberCampaignEntity {
  int? id;
  int? campaignId;
  int? userId;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserCampaignEntity? user;

  MemberCampaignModel({
    this.id,
    this.campaignId,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.user,
  });

  factory MemberCampaignModel.fromJson(Map<String, dynamic> json) => MemberCampaignModel(
    id: json["id"],
    campaignId: json["campaign_id"],
    userId: json["user_id"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    user: json["user"] == null ? null : UserCampaignModel.fromJson(json["user"]),
  );


}

class UserCampaignModel extends UserCampaignEntity {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  String? phoneNumber;
  String? role;
  dynamic createdAt;
  dynamic updatedAt;

  UserCampaignModel({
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

  factory UserCampaignModel.fromJson(Map<String, dynamic> json) => UserCampaignModel(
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
