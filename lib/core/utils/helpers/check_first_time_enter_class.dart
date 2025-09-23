
import 'package:shared_preferences/shared_preferences.dart';


class CheckFirstTimeEnterClass{


  static Future<bool> checkFirstTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? seen = prefs.getBool('seen');
    if (seen == null || seen == false) {
      // First time
      return true;
    } else {
      // Not first time
      return false;
    }
  }

}