import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/helpers/validator.dart';


class LocationParam extends Validator{
  String? lng;
  String ?lat;

  LocationParam(this.lng,this.lat);

  factory LocationParam.newParam(){
    return LocationParam( null, null);

  }
factory LocationParam. setParam(String?lng,String?lat){
    return LocationParam(lng, lat);


}
  Future<Map<String,dynamic>>toJsonUser()async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final USER_ID = sharedPreferences.getInt('userID');
    return {
      'userID':USER_ID,
      'lat':lat,
      'lng':lng
    };
  }
Future<Map<String,dynamic>>toJsonGuide()async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final USER_ID = sharedPreferences.getInt('userID');
    return {
      'guideID':USER_ID,
      'lat':lat,
      'lng':lng
    };
  }

  LocationParam copyWith({
    String? lng,
    String ?lat,
}){
    return LocationParam( lng??this.lng, lat??this.lat);
}

}