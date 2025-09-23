


class TripsEntity {
  bool? success;
  String? message;
  List<OneTripEntity>? data;

  TripsEntity({
    this.success,
    this.message,
    this.data,
  });



}

class OneTripEntity {
  int? id;
  int? officeId;
  String? type;
  String? regimentName;
  int? daysNumMakkah;
  int? daysNumMadinah;
  String? price;
  DateTime? startDate;
  DateTime? endDate;
  int? isActive;
  int? numOfReservations;
  int? enrollNum;
  int? tripCode;
  DateTime? createdAt;
  DateTime? updatedAt;
  TripOfficeEntity? office;
String?getEndDateDay(){
  if(endDate==null){
    return 'no date';

  }
  String date = '${endDate!.day}/${endDate!.month}';
  return date;
}
String? typeOfTrip(){
  if(type==null){
    return 'no type';

  }
  if(type == 'hajj'){
    return 'حج';
  }else{
    return 'عمرة';
  }
}
  String?getStartDateDay(){
    if(startDate==null){
      return 'no date';

    }
    String date = '${startDate!.day}/${startDate!.month}';
    return date;
  }
  OneTripEntity({
    this.id,
    this.officeId,
    this.type,
    this.regimentName,
    this.daysNumMakkah,
    this.daysNumMadinah,
    this.price,
    this.startDate,
    this.endDate,
    this.isActive,
    this.numOfReservations,
    this.enrollNum,
    this.tripCode,
    this.createdAt,
    this.updatedAt,
    this.office,
  });



}

class TripOfficeEntity {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  TripOfficeEntity({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });



}
