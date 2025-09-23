
class PrayersEntity {
  bool? success;
  String? message;
  List<OnePrayerEntity>? data;

  PrayersEntity({
    this.success,
    this.message,
    this.data,
  });




}

class OnePrayerEntity {
  int? id;
  String? title;
  String? content;
  dynamic createdAt;
  dynamic updatedAt;

  OnePrayerEntity({
    this.id,
    this.title,
    this.content,
    this.createdAt,
    this.updatedAt,
  });


}
