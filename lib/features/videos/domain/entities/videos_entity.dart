


class VideosEntity {
  bool? success;
  List<VideosInformationEntity>? videosEducational;
  List<VideosInformationEntity>? videosDocumentary;

  VideosEntity({
    this.success,
    this.videosEducational,
    this.videosDocumentary,
  });



}

class VideosInformationEntity {
  int? id;
  String? title;
  String? description;
  String? videoPath;
  String? category;
  dynamic createdAt;
  dynamic updatedAt;

  VideosInformationEntity({
    this.id,
    this.title,
    this.description,
    this.videoPath,
    this.category,
    this.createdAt,
    this.updatedAt,
  });




}
