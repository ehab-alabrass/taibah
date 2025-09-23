


class ShowRequestEntity {
  String? message;
  bool? status;
  RequestInformationEntity? request;
  TripRequestEntity? trip;

  ShowRequestEntity({
    this.message,
    this.status,
    this.request,
    this.trip,
  });



}

class RequestInformationEntity {
  int? id;
  int? tripId;
  int? userId;
  int? hotelMadinahId;
  int? hotelMakkahId;
  int? transportId;
  int? roomMakkahId;
  int? roomMadinahId;
  int? transportSeatId;
  int? pilgrimId;
  String? totalCost;
  int? isPaid;
  String? isAccept;
  String? refuseReason;
  DateTime? createdAt;
  DateTime? updatedAt;

  RequestInformationEntity({
    this.id,
    this.tripId,
    this.userId,
    this.hotelMadinahId,
    this.hotelMakkahId,
    this.transportId,
    this.roomMakkahId,
    this.roomMadinahId,
    this.transportSeatId,
    this.pilgrimId,
    this.totalCost,
    this.isPaid,
    this.isAccept,
    this.refuseReason,
    this.createdAt,
    this.updatedAt,
  });

  double cost(){
    double value = double.parse(totalCost!);
    return value;
  }
String status(){
  if(isAccept=='pending'){
    return 'حالة الطلب : معلق';
  }else if(isAccept=='refuse'){
    return 'حالة الطلب : مرفوض';
  }else{
    if(isPaid==0){
      return 'حالة الطلب : مقبول بإنتظار الدفع';
    }else{
      return 'حالة الطلب : مكتمل';
    }
  }
}

}

class TripRequestEntity {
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

  TripRequestEntity({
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
  });


}
