import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/helpers/check_first_time_enter_class.dart';
import 'package:taibah/features/auth/presentation/pages/register_screen.dart';
import 'package:taibah/core/utils/home/screens/home_page.dart';
import 'package:taibah/features/home/presentation/pages/home_page_guide.dart';
import '../../../features/auth/presentation/pages/splash_screen.dart';
class InitialScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _InitialScreen();
  }

}
class _InitialScreen extends State<InitialScreen> {

  String ? token;
  String?role;
  @override
  void initState() {

    super.initState();
    getToken();
  }

  Future<void> getToken()async{
    final sharedPreferences = await SharedPreferences.getInstance();
     setState(() {
       token =  sharedPreferences.getString('token');
       role =sharedPreferences.getString('role');

     });

  }
  @override
  Widget build(BuildContext context) {

    return FutureBuilder<bool>(

      future: CheckFirstTimeEnterClass.checkFirstTime(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          log('enter to splash screen');
        }
        if (snapshot.hasData && snapshot.data == false) {
          log('token in initial screen : $token');
          if(token == ''|| token ==null){
            log('enter to register screen');

            return RegisterScreen();
          }
          if(role == 'guide'){
            log('enter to home screen guide');

            return HomePageGuide();
          }
          log('enter to home screen');

          return HomePage();
        } else {
          log('enter to onboarding screen');

          return SplashScreen();
        }
      },
    );
  }


}
