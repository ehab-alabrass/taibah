// To parse this JSON data, do
//
//     final videoEntity = videoEntityFromJson(jsonString);



class VideoEntity {
  bool? success;
  VideoDataEntity? video;

  VideoEntity({
    this.success,
    this.video,
  });



}

class VideoDataEntity {
  int? id;
  String? filename;
  String? title;
  String? url;
  DateTime? createdAt;
  DateTime? updatedAt;

  VideoDataEntity({
    this.id,
    this.filename,
    this.title,
    this.url,
    this.createdAt,
    this.updatedAt,
  });

 }
