



class GuideCampaignEntity {
  String? message;
  GuideCampaignDataEntity? data;

  GuideCampaignEntity({
    this.message,
    this.data,
  });



}

class GuideCampaignDataEntity {
  int? id;
  int? guideId;
  int? tripId;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<MemberCampaignEntity>? members;

  GuideCampaignDataEntity({
    this.id,
    this.guideId,
    this.tripId,
    this.createdAt,
    this.updatedAt,
    this.members,
  });



}

class MemberCampaignEntity {
  int? id;
  int? campaignId;
  int? userId;
  DateTime? createdAt;
  DateTime? updatedAt;
  UserCampaignEntity? user;

  MemberCampaignEntity({
    this.id,
    this.campaignId,
    this.userId,
    this.createdAt,
    this.updatedAt,
    this.user,
  });



}

class UserCampaignEntity {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  String? phoneNumber;
  String? role;
  dynamic createdAt;
  dynamic updatedAt;

  UserCampaignEntity({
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
  String getFullName(){
    String name = '${firstName} ${lastName}' ;
    return name;
  }



}
