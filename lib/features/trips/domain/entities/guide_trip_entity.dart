

class TripGuideEntity {
  String? message;
  bool? status;
  TripInformationEntity? trip;

  TripGuideEntity({
    this.message,
    this.status,
    this.trip,
  });



}

class TripInformationEntity {
  int? id;
  int? officeId;
  String? type;
  String? regimentName;
  int? daysNumMakkah;
  int? daysNumMadinah;
  String? price;
  DateTime? startDate;
  DateTime? endDate;
  int? capacity;
  int? rest;
  int? isActive;
  int? isOpen;
  int? isStart;
  int? transportId;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripInformationEntity({
    this.id,
    this.officeId,
    this.type,
    this.regimentName,
    this.daysNumMakkah,
    this.daysNumMadinah,
    this.price,
    this.startDate,
    this.endDate,
    this.capacity,
    this.rest,
    this.isActive,
    this.isOpen,
    this.isStart,
    this.transportId,
    this.createdAt,
    this.updatedAt,
  });



}
