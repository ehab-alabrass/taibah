

import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/helpers/validator.dart';

class RequestParam extends Validator{
  int?userID;
  int?tripID;
  int?roomMakkahID;
  int?roomMadinahID;
  int?transportID;
  int?seatID;
  int?hotelMakkahID;
  int?hotelMadinahID;
  XFile?personalImage;
  XFile?passport;
  XFile?identity;
  String?healthState;
 DateTime?birthDate;

  RequestParam({
    this.userID,
    this.tripID,
    this.roomMakkahID,
    this.roomMadinahID,
    this.transportID,
    this.seatID,
    this.hotelMakkahID,
    this.hotelMadinahID,
    this.personalImage,
    this.passport,
    this.identity,
    this.healthState,
    this.birthDate,

    // this.transportSeatID,
  });

  // Factory method with all null values
  factory RequestParam.newParam() {
    return RequestParam(
      userID: null,
      tripID: null,
      roomMakkahID: null,
      roomMadinahID: null,
      transportID: null,
      seatID: null,
      hotelMakkahID: null,
      hotelMadinahID: null,
      personalImage: null,
      passport: null,
      identity: null,
      healthState: 'بصحة جيدة',
      birthDate: null,

    );
  }

  // copyWith method
  RequestParam copyWith({
    int? userID,
    int? tripID,
    int? roomMakkahID,
    int?roomMadinahID,
    int? transportID,
    int?seatID,
    int? hotelMakkahID,
    int?hotelMadinahID,
    XFile? personalImage,
    XFile? passport,
    XFile? identity,
    int? numberOfSeats,
    String? healthState,
    DateTime? birthDate,

  }) {
    return RequestParam(
      userID: userID ?? this.userID,
      tripID: tripID ?? this.tripID,
      roomMakkahID: roomMakkahID ?? this.roomMakkahID,
      roomMadinahID: roomMadinahID??this.roomMadinahID,
      transportID: transportID ?? this.transportID,
      seatID: seatID??this.seatID,
      hotelMakkahID: hotelMakkahID ?? this.hotelMakkahID,
      hotelMadinahID: hotelMadinahID??this.hotelMadinahID,
      personalImage: personalImage ?? this.personalImage,
      passport: passport ?? this.passport,
      identity: identity ?? this.identity,
      healthState: healthState ?? this.healthState,
      birthDate: birthDate ?? this.birthDate,
    );
  }
  void setPassport(XFile? file){
    passport = file;
  }
  void setIdentity(XFile? file){
    identity = file;
  }
  void setPersonalImage(XFile? file){
    personalImage = file;
  }
// void setTransportSeatID(int?id){
//     transportSeatID = id;
// }
  void setHotelID(int? id){
    hotelMakkahID =id;
  }
  void setRoomMakkahID(int? id){
    roomMakkahID =id;
  }
  void setRoomMadinahID(int? id){
    roomMadinahID =id;
  }
  void setTransportID(int? id){
    transportID =id;
  }
  void setSeatID(int? id){
    seatID =id;
  }
 Future<FormData> toJson(int tripID,int transportId,int hotelMakkahID,int hotelMadinahID) async{
    MultipartFile pass =await MultipartFile.fromFile(
        passport!.path, filename: passport!.name);
    MultipartFile person =await MultipartFile.fromFile(
        personalImage!.path, filename: personalImage!.name);
    MultipartFile ident =await MultipartFile.fromFile(
        identity!.path, filename: identity!.name);
    final sharedPreferences = await SharedPreferences.getInstance();
    final USERID = await  sharedPreferences.getInt('userID');

    return FormData.fromMap({
      'user_id': USERID,
      'trip_id': tripID,
      'room_makkah_id': roomMakkahID,
      'room_madinah_id': roomMadinahID,
      'transport_id': transportId,
      'transport_seat_id':seatID,
      'hotel_makkah_id': hotelMakkahID,
      'hotel_madinah_id': hotelMadinahID,
      'personal_image': person,
      'passport': pass,
      'identity': ident,
      'health_state': healthState,
      'birth_date': birthDate,

    });
  }

}
/*
*  log('passport : $pass\n'
        'iden : $ident\n'
        'person : $person\n'
        'user id : $USER_ID\n'
        'trip id : $tripID'
        'room_id : $roomMakkahID\n'
        'trans : $transportID\n'
        'hotel id : $hotelMakkahID\n'
        'iden nimber : $identityNumber\n'
        'full : $healthState\n'
        'birthDate : $birthDate\n'
        'phone : $phone');*/