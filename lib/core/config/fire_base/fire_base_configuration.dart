import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;
import 'package:firebase_messaging/firebase_messaging.dart';
import '../../../main.dart';
import 'notificationDetailes.dart';

class FireBase {
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  Future<void> showNotification(message) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
    AndroidNotificationDetails(
        'high_importance_channel', 'High Importance Notifications',
        channelDescription:
        'This channel is used for important notification',
        icon: '@drawable/logo', // استخدم اسم الأيقونة هنا
        importance: Importance.defaultImportance);

    const NotificationDetails platformChannelSpecifics =
    NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
        0, '${message.tilte}', '${message.body}', platformChannelSpecifics);
  }

//   after download firebase local notification
  final androidChannel = const AndroidNotificationChannel(
      'high_importance_channel', 'High Importance Notifications',
      description: 'This channel is used for important notification',
      importance: Importance.defaultImportance);
  final localNotifications = FlutterLocalNotificationsPlugin();

  void initAndroidChannel(message) {
    final localNotifications = FlutterLocalNotificationsPlugin();
    final notification = message.notification;
    if (notification == null) return;
    localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
            androidChannel.id, androidChannel.name,
            channelDescription: androidChannel.description,
            icon: '@drawable/logo'),
      ),
      payload: jsonEncode(message.toMap()),
    );
  }



  firebaseMessagingForegroundHandler() {
    //رح تضل مفتوحة هي الفانكشن
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification == null) return;
      initAndroidChannel(message);
      final data = message.data;
      if (data != null &&
          data is Map<String, dynamic> &&
          data.containsKey('data')) {
        String dataList = data['data'];
        print("dataList ${dataList}");
        var dataList1 = jsonDecode(dataList);
        print("dataList Decode ${dataList}");
        print("dataList Decode 1 ${dataList1[0]}");

        String description = data['description'];
        print("description ${description}");
        String id = data['id'];
        print("id ${id}");
        String type = data['type'];
        print("type ${type}");
      }
    });
  }



  backgroundInteraction() {
    // Also handle any interaction when the app is in the background via a Stream listener
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      if (message.notification != null) {
        print(
            "------------------------------------------------------------interaction ");
        navigatorKey.currentState!
            .pushNamed(NotificationDetailes.route, arguments: message);
        print("message.notification   ${message.notification}");
        // print("message.data   ${message.data}");
        print("message.notification.title   ${message.notification!.title}");
        print("message.notification.body   ${message.notification!.body}");
      }
    });
  }


  terminatedInteraction() async {
    // Get any messages which caused the application to open from a terminated state.
    RemoteMessage? initialMessage =
    await FirebaseMessaging.instance.getInitialMessage();

    // If the message also contains a data property  navigate to a screen
    if (initialMessage != null) {
      print(
          "---------------------------------------------------------terminated interaction ");
      navigatorKey.currentState!
          .pushNamed(NotificationDetailes.route, arguments: initialMessage);
    }
  }

  void handlmessage(RemoteMessage? message) {
    if (message == null) return;
    navigatorKey.currentState!
        .pushNamed(NotificationDetailes.route, arguments: message);
  }

  Future initLocalNotification() async {
    const ios = IOSInitializationSettings();
    const android = AndroidInitializationSettings('@drawable/logo');
    const settings = InitializationSettings(android: android, iOS: ios);

    await localNotifications.initialize(settings,
        onSelectNotification: (payload) {
          final message = RemoteMessage.fromMap(jsonDecode(payload!));
          handlmessage(message);
        });
    final platform = localNotifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await platform?.createNotificationChannel(androidChannel);
  }

  Future initPushNotifications() async {
    print("initPushNotifications*********");
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );
    firebaseMessagingForegroundHandler();
    terminatedInteraction(); //termenated
    backgroundInteraction();
  }

  Future<void> initNotifications() async {
    await FirebaseMessaging.instance.requestPermission();
    final fcMToken = await FirebaseMessaging.instance.getToken();
    print('Token:${fcMToken}');
    initPushNotifications();
    initLocalNotification();
  }
}
// getPermissionToMyApp() async {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//
//   //this is for apple and web without android
//   NotificationSettings settings = await messaging.requestPermission(
//     alert: true,
//     //notification
//     announcement: false,
//     //contant notification
//     badge: true,
//     //counter to unreded measseages
//     carPlay: false,
//     criticalAlert: false,
//     provisional: false,
//     sound: true,
//   );
//
//   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//     print('User granted permission');
//   } else if (settings.authorizationStatus ==
//       AuthorizationStatus.provisional) {
//     print('User granted provisional permission');
//   } else {
//     print('User declined or has not accepted permission');
//   }
// }

// Future<String?> getAccessToken() async {
//   final serviceAccountJson = {
//     "type": "service_account",
//     "project_id": "taibah-5d5f8",
//     "private_key_id": "e8c00adeb744ceff2764cda29425786d3d010579",
//     "private_key":
//     "-----BEGIN PRIVATE KEY-----\nMIIEvAIBADANBgkqhkiG9w0BAQEFAASCBKYwggSiAgEAAoIBAQCQhOY1vFXFHigq\nEKybnWb7ZZS/5QlKikCKqKQbvmLl2NjGGjXEJbqTX295Wrawveh3w2C7xLjPEmgR\nsuLXA5ubhLZkDU8CG1651jzXpe/XB6vNxpYu8D1bYQF28NjFNwKfbzH3DXG5TzlZ\njsZOBRefx8KihVtL+orVBoSgFvEOebZAhJIlue5lk8tv9Mlm2AuSCsCtw60JkdvD\nnc96VGTzk2J2upwt87K9eMDNp74oEVX0dNaXNAdMUvroGgmkzo/PDznvE7I8ZcqE\n+pPYvP9na+HKXS/sJbi66o+f9A0K7E0qLdgEWvrbvJmo+bi2S6GZAnldKp6BJRp1\nsgqyOUL1AgMBAAECggEAAicPhHwn6M35hzjfCmT5XiQC80HEeQB2ToGwUJ8z0lDu\nbu0jD6cfZL6xdR7wwi4iU3P7YyuBbo6FpvztGoq5yI5ug91nhNdD16+7BfNcQ5w9\nTLXTUfpvOJ4x74x8gtAJ7OThfjXMWYyZPwPcpuOewXBY1u7TtV3wdWYmy8rTr9nU\nA54WuInA3ghJp/IPc/NqZBY+ZFdc5133BSwkecuEbwKpmFbnzsLqDhA3KXqhViAi\nAUCahi08CvwRzLUXOlqd1F0XnhRNRMvhM5y0kfJV0YjXI6Eu8Ag1gU4GWQOPLL60\n1mEaFK3eQJj63bK2bwJnz7ABKnof4T+txlcd9XzyaQKBgQDKU9Z10pj1BUwDeIfL\n4QarHGl3zbOvnyHn4/7DNNjJMf6nnZFQM4Q1tqJfVimRU7RPcqdKnF5rlAkvrnxX\nrL4u2GzLH0xAFzushT424M1fEQcy4cNlUfxemlI6Q+DfTGO5I9Et32bvXnECdIvJ\nEhEaeAmMKkLXROLZSfRKfKYleQKBgQC220RaIqSJTrdtZ4kXAYWv3JgkJMJmeJFc\nGcZYz9WuCPjLD0rcvVBxGBlYUH1Y7BTZFYSUfr01eraBntagemiOASasLm5+Jzk+\nsXjPKdMXKn1rp5pN4u2K9lW0h3vz4SuI1rm3Dt82unPQb7g1V6hJJzs1IeDP/Q74\n3JfdxL9WXQKBgFFwG3ODWBPPlQAUpLw4kCGRpxYU0w2OhOw8xg+2lses+u5mqtXY\nVo/0OjkbilG3mm0cHiAW/p5YkLYDioMTwd1DOc8sgtmNQHS5kQgvxhpM1VPysV53\n+Jfvj8dqCPp4We9sbkcDlAAnSF+Pn7BIOGAqDtW/MPZLAPArJ0xQDeQpAoGAZtDv\npAbqoVIjjV60FL2EYBgXa+tHa7rLcRAFGRbzvUHKMtNMcsX4Hz8/sQrBEGjeaBnT\nTHPfC90OFeAsKlvpwj8fcZ1B/6kqZPgBR+rqiJIZp5i8CKNakdJk6ndr2Pt5MR4b\nmrTACdPZHxBScZvyQf/PKNb9w7U03/WZZtckBvkCgYAuMGwQIIpNuMbGf5aj3UJs\niMnYoXcxbYq7mis3frlEJzqZNzTuxIHdUDO4/H9Y51i3WrMJ9rFPG5hGvmhGz1PU\nwrcq4mIByv2jnQkw3EFbBWDqPj1ja8uqX7OFrsKtYPKQFC4VVJBRH7DjLtNrjfT4\nIfzRvu5uohxa/K6pFcasjQ==\n-----END PRIVATE KEY-----\n",
//     "client_email":
//     "firebase-adminsdk-fbsvc@taibah-5d5f8.iam.gserviceaccount.com",
//     "client_id": "108075018036794584390",
//     "auth_uri": "https://accounts.google.com/o/oauth2/auth",
//     "token_uri":"https://oauth2.googleapis.com/token",
//     "auth_provider_x509_cert_url":
//     "https://www.googleapis.com/oauth2/v1/certs",
//     "client_x509_cert_url":
//     "https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-fbsvc%40taibah-5d5f8.iam.gserviceaccount.com",
//     "universe_domain": "googleapis.com"
//   };
//
//   List<String> scopes = [
//     "https://www.googleapis.com/auth/userinfo.email",
//     "https://www.googleapis.com/auth/firebase.database",
//     "https://www.googleapis.com/auth/firebase.messaging"
//   ];
//
//   try {
//     http.Client client = await auth.clientViaServiceAccount(
//         auth.ServiceAccountCredentials.fromJson(serviceAccountJson), scopes);
//     //get access token
//     auth.AccessCredentials credentials =
//     await auth.obtainAccessCredentialsViaServiceAccount(
//         auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
//         scopes,
//         client);
//
//     client.close();
//     print(
//         "Access Token: ${credentials.accessToken.data}"); // Print Access Token
//     return credentials.accessToken.data;
//   } catch (e) {
//     print("Error getting access token: $e");
//     return null;
//   }
// }
// FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   final notification = message.notification;
//   if (notification == null) return;
//   // هنا يمكنك تنفيذ الإجراءات الخاصة بك عندما يكون التطبيق مُغلقًا أو في الخلفية
//   if (notification == null) return;
//   localNotifications.show(
//     notification.hashCode,
//     notification.title,
//     notification.body,
//     NotificationDetails(
//       android: AndroidNotificationDetails(
//           androidChannel.id, androidChannel.name,
//           channelDescription: androidChannel.description,
//           icon: '@drawable/logo'),
//     ),
//     payload: jsonEncode(message.toMap()),
//   );
// }