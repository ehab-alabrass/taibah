
class OfficeEntity {
  bool? success;
  OfficeDataEntity? data;
  String? message;

  OfficeEntity({
    this.success,
    this.data,
    this.message,
  });


}

class OfficeDataEntity {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  OfficeDataEntity({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });

}