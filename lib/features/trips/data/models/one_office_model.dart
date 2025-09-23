import 'package:taibah/features/trips/domain/entities/one_office_entity.dart';

class OneOfficeModel extends OneOfficeEntity {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  OneOfficeModel({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory OneOfficeModel.fromJson(Map<String, dynamic> json) => OneOfficeModel(
    id: json["id"],
    name: json["name"],
    address: json["address"],
    licenseNumber: json["license_number"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "address": address,
    "license_number": licenseNumber,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}