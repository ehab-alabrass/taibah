import 'dart:developer';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/core/utils/constanst/constants.dart';
import 'package:taibah/core/utils/shared/initial_screen.dart';
import 'core/config/fire_base/fire_base_configuration.dart';
import 'generated/l10n.dart';
var fcMToken;
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message,) async {
  await FireBase().showNotification(message);

  final notification = message.notification;
  if (notification == null) return;
  if (WidgetsBinding.instance.lifecycleState != AppLifecycleState.resumed) {
    log('${notification.title}');
    log('${notification.body}');
    log('${message.data}');
    log("message information done");
    // FireBase().initAndroidChannel(message);
  }
}

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  final sharedPreferences = await SharedPreferences.getInstance();
  Stripe.publishableKey = stripePublishKey;
// sharedPreferences.setBool('seen', false);

//  sharedPreferences.remove('token');


  log('token is : ${sharedPreferences.getString('token')}');
  Platform.isAndroid
      ? await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyCGj7phqH-r7zcSWbXW3K_bfhg1DYxnpTI",
          appId: "1:58869349496:android:4aaced6fa1bfc272e6418d",
          messagingSenderId: "58869349496",
          projectId: "taibah-5d5f8"))
      : await Firebase.initializeApp();
  await FirebaseMessaging.instance.requestPermission();
  fcMToken = await FirebaseMessaging.instance.getToken();

  log('FCM Token : ${fcMToken}');

  FirebaseMessaging.onBackgroundMessage(
       firebaseMessagingBackgroundHandler);
  await FireBase().initNotifications();
  runApp(const MyApp());
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context,child) {
        return   MaterialApp(
          theme: ThemeData(
            drawerTheme: DrawerThemeData(
              backgroundColor: AppColors.fourthColor
            ),
            appBarTheme: AppBarTheme(

              backgroundColor: AppColors.fourthColor,
              titleTextStyle: TextStyle(color: AppColors.primary,fontSize: 20.sp,fontWeight: FontWeight.bold)
            )
          ),
             locale: const Locale('ar'),
            supportedLocales: const [
              Locale('en'), // English
              Locale('ar'), // Arabic
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              S.delegate,

            ],

          debugShowCheckedModeBanner: false,
          home:Scaffold(
            body: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/background.jpg',
                    fit: BoxFit.fill,
                  ),
                ),
                InitialScreen(),
              ],

            ),
          )
        );
}
    );
  }
}

