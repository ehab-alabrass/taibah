import 'package:shared_preferences/shared_preferences.dart';

class LocalDataItemsHelper{

  int ? userID;


   void setUserID(SharedPreferences sha){
    userID = sha.getInt('userID');
  }

  int?getUserID(){
     return userID;
  }

}