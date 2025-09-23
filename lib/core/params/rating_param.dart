import 'package:shared_preferences/shared_preferences.dart';

import '../utils/helpers/validator.dart';

class RatingParam extends Validator{
  String?comment;
  int?rate;

  RatingParam(this.comment,this.rate);
  factory RatingParam.newParam(){
    return RatingParam(null,1);
  }
void setRate(int? num){
   rate = num;
}
  RatingParam  copyWith({
    String?comment,
    int?rate,
}){
    return RatingParam(
      comment??this.comment,
      rate??this.rate,
    );
}
 Future< Map<String,dynamic>> toJsonTrip(int id)async{
   final sharedPreferences = await SharedPreferences.getInstance();
   final USER_ID = sharedPreferences.getInt('userID');
    return {
      'user_id':USER_ID,
      'trip_id':id,
      'comment':comment,
      'rate':rate

    };
  }
 Future< Map<String,dynamic>> toJsonGuide(int id)async{
   final sharedPreferences = await SharedPreferences.getInstance();
   final USER_ID = sharedPreferences.getInt('userID');
    return {
      'user_id':USER_ID,
      'guide_id':id,
      'comment':comment,
      'rate':rate
    };
  }



}