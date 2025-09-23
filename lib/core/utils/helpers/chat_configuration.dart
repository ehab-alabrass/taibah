// import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
//
// class ChatConfiguration{
//   late PusherChannelsFlutter _pusher;
//
//   String PUSHER_APP_ID="2018602";
//   String PUSHER_APP_KEY="52f7dede3971bbe93758";
//  String PUSHER_APP_SECRET="dfdb37a226f5c80fe541";
//  String PUSHER_APP_CLUSTER="eu";
//
//  Future<void> initPusher(onEvent , {channelName = 'chat.room',roomId})async{
//    _pusher = PusherChannelsFlutter.getInstance();
//    try{
//      await _pusher.init(
//          apiKey: PUSHER_APP_KEY,
//          cluster: PUSHER_APP_CLUSTER,
//      );
//
//
//    }
//
//  }
// }