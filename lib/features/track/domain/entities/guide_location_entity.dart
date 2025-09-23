class GuideLocationEntity {
  String? message;
  GuideLocationDataEntity? data;

  GuideLocationEntity({
    this.message,
    this.data,
  });




}

class GuideLocationDataEntity {
  int? id;
  int? guideId;
  String? lng;
  String? lat;
  dynamic createdAt;
  dynamic updatedAt;

  GuideLocationDataEntity({
    this.id,
    this.guideId,
    this.lng,
    this.lat,
    this.createdAt,
    this.updatedAt,
  });




}