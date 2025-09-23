import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/helpers/check_first_time_enter_class.dart';

import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    return _SplashScreen();
  }
 

}

class _SplashScreen extends State<SplashScreen>{

  Timer ? _timer;
  @override
  void initState(){
    super.initState();
    Duration splashDuration = const Duration(seconds: 3);


 _timer=   Timer(splashDuration, (){
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_)=> OnboardingScreen()));

    });
  }


  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer to prevent callback after dispose
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
   return Scaffold(

     body: Stack(
       children: [
         Positioned.fill(
           child: Image.asset(
             'assets/images/kabah.jpg',
             fit: BoxFit.cover,
           ),
         ),
       ],
     ),
   );
  }
  
}