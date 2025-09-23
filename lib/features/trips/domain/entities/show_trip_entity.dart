




class ShowTripEntity {
  String? message;
  bool? status;
  TripInformationEntity? trip;

  ShowTripEntity({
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
  int? transportId;
  int? capacity;
  int? rest;
  int? isActive;
  int? isOpen;
  int? isStart;
  DateTime? createdAt;
  DateTime? updatedAt;
  TransportTripEntity? transport;
  List<HotelTripEntity>? hotels;
  CampaignTripEntity? campaign;
  OfficeTripEntity? office;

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
    this.transportId,
    this.capacity,
    this.rest,
    this.isActive,
    this.isOpen,
    this.isStart,
    this.createdAt,
    this.updatedAt,
    this.transport,
    this.hotels,
    this.campaign,
    this.office,
  });


  String?getEndDate(){
    if(endDate == null){
      return null;
    }
    String ? date = '${endDate!.year}-${endDate!.month}-${endDate!.day}';
    return date;

  }
  String?getStartDate(){
    if(endDate == null){
      return null;
    }
    String ? date = '${startDate!.year}-${startDate!.month}-${startDate!.day}';
    return date;
  }
HotelTripEntity ? getMakkahHotel(){
    if(hotels!.first.address=='مكة'){
      return hotels!.first;
    }
    return hotels![1];
}
int ? getMakkahHotelID(){
    if(hotels!.first.address=='مكة'){
      return hotels!.first.id;
    }
    return hotels![1].id;
}
  int ? getMadinahHotelID(){
    if(hotels!.first.address=='مكة'){
      return hotels![1].id;
    }
    return hotels!.first.id;
  }
  HotelTripEntity ? getMadinahHotel(){
    if(hotels!.first.address=='مكة'){
      return hotels![1];
    }
    return hotels!.first;
  }
String ? getTransport(){
    if(transport!.transportType == 'overland'){
      return 'برية';
    }else{
      return 'جوية';
    }

}
String ?getGuideName(){
    String name = '${campaign!.guide!.firstName} ${campaign!.guide!.lastName} ';
    return name;
}
}

class CampaignTripEntity {
  int? id;
  int? guideId;
  int? tripId;
  DateTime? createdAt;
  DateTime? updatedAt;
  GuideTripEntity? guide;

  CampaignTripEntity({
    this.id,
    this.guideId,
    this.tripId,
    this.createdAt,
    this.updatedAt,
    this.guide,
  });




}

class GuideTripEntity {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  dynamic emailVerifiedAt;
  String? phoneNumber;
  String? role;
  dynamic createdAt;
  dynamic updatedAt;

  GuideTripEntity({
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



}

class HotelTripEntity {
  int? id;
  int? officeId;
  String? hotelName;
  String? rate;
  String? address;
  dynamic createdAt;
  dynamic updatedAt;
  PivotTripEntity? pivot;
  List<RoomTripEntity>? rooms;

  HotelTripEntity({
    this.id,
    this.officeId,
    this.hotelName,
    this.rate,
    this.address,
    this.createdAt,
    this.updatedAt,
    this.pivot,
    this.rooms,
  });



}

class PivotTripEntity {
  int? tripId;
  int? hotelId;

  PivotTripEntity({
    this.tripId,
    this.hotelId,
  });




}

class RoomTripEntity {
  int? id;
  int? hotelId;
  String? roomType;
  String? price;
  dynamic createdAt;
  dynamic updatedAt;

  RoomTripEntity({
    this.id,
    this.hotelId,
    this.roomType,
    this.price,
    this.createdAt,
    this.updatedAt,
  });




}

class OfficeTripEntity {
  int? id;
  String? name;
  String? address;
  int? licenseNumber;
  DateTime? createdAt;
  DateTime? updatedAt;

  OfficeTripEntity({
    this.id,
    this.name,
    this.address,
    this.licenseNumber,
    this.createdAt,
    this.updatedAt,
  });



}

class TransportTripEntity {
  int? id;
  int? officeId;
  String? companyName;
  String? description;
  String? transportType;
  int? costForOnePassenger;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<TransportTripEntitySeat>? transportSeats;

  TransportTripEntity({
    this.id,
    this.officeId,
    this.companyName,
    this.description,
    this.transportType,
    this.costForOnePassenger,
    this.createdAt,
    this.updatedAt,
    this.transportSeats,
  });




}

class TransportTripEntitySeat {
  int? id;
  int? transportId;
  String? seat;
  String? price;
  DateTime? createdAt;
  DateTime? updatedAt;

  TransportTripEntitySeat({
    this.id,
    this.transportId,
    this.seat,
    this.price,
    this.createdAt,
    this.updatedAt,
  });




}
