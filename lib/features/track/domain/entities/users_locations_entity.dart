
class UsersLocationsEntity {
  String? message;
  List<OneUserLocationEntity>? data;

  UsersLocationsEntity({
    this.message,
    this.data,
  });



}

class OneUserLocationEntity {
  int? id;
  int? groupId;
  int? userId;
  String? userName;
  String? lng;
  String? lat;
  dynamic createdAt;
  dynamic updatedAt;

  OneUserLocationEntity({
    this.id,
    this.groupId,
    this.userId,
    this.userName,
    this.lng,
    this.lat,
    this.createdAt,
    this.updatedAt,
  });



}
