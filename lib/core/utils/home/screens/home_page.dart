import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/core/utils/home/screens/main_page.dart';
import 'package:taibah/core/utils/home/screens/my_trip_page.dart';
import 'package:taibah/core/utils/shared/pages/service_unavailable_page.dart';
import 'package:taibah/features/chat/presentation/pages/chat_home_page.dart';
import 'package:taibah/features/track/presentation/pages/user_location_track_page.dart';

import '../../../../features/prayer times/presentation/pages/prayer_times.dart';
import '../../middleware/available_service_middleware.dart';
import '../../middleware/request_status_middleware.dart';
import '../../shared/pages/requset_un_send_page.dart';

class HomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _HomePage();
  }

}

class _HomePage extends State<HomePage>{
  final mainNavKey = GlobalKey<NavigatorState>();
  final benefitsNavKey = GlobalKey<NavigatorState>();
  final tripNavKey = GlobalKey<NavigatorState>();
  final guideNavKey = GlobalKey<NavigatorState>();
  final prayersNavKey = GlobalKey<NavigatorState>();
  int selectedTap = 0;
  final  screens= [
   MainPage(),
    AvailableServiceMiddleware(
      availableScreen:const ChatHomePage(),
      // unavailableScreen: ServiceUnavailablePage(),
    ),
    RequestStatusMiddleware(
      availableScreen: MyTripPAge(),
      // unavailableScreen: RequsetUnSendPage(),
    ),

     AvailableServiceMiddleware(
       availableScreen:UserLocationTrackPage(),
       // unavailableScreen: ServiceUnavailablePage(),
     ),
    const PrayerTimesPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return
      Stack(children: [ Positioned.fill(
      child: Image.asset(
        'assets/images/background.jpg',
        fit: BoxFit.fill,
      ),
    ),
      Scaffold(
        backgroundColor: Colors.transparent,

      body: screens[selectedTap],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColors.fourthColor,
        selectedItemColor: Colors.white,
        unselectedItemColor:AppColors.primary,
        type: BottomNavigationBarType.fixed,
        onTap: (index)=>setState(() =>selectedTap = index),
        currentIndex: selectedTap,
        items:  const[
          BottomNavigationBarItem(icon: Icon(Icons.home),label: "الرئيسية"),
          BottomNavigationBarItem(icon: Icon(Icons.chat),label: "الدردشة"),
          BottomNavigationBarItem(icon: Icon(Icons.airplane_ticket),label: "رحلتي"),
          BottomNavigationBarItem(icon: Icon(Icons.edit_location_sharp),label: "أرشدني"),
          BottomNavigationBarItem(icon: Icon(Icons.mosque),label: "صلواتي"),
        ],
      ),
    )]);
  }

}