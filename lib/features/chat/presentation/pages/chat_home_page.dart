import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/chat/data/data_sources/remote/chat_remote_data_source.dart';
import 'package:taibah/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';
import 'package:taibah/features/chat/domain/use_cases/get_chat_room_use_case.dart';
import 'package:taibah/features/chat/presentation/manager/blocs/get_chat_room/get_chat_room_bloc.dart';
import 'package:taibah/features/chat/presentation/widgets/MessageListComponent.dart';

import '../../../../core/navigator_utils.dart';
import '../../../../core/pusher_config.dart';
import '../../data/models/chat_room_model.dart';


class ChatHomePage extends StatefulWidget {
  const ChatHomePage({super.key});

  @override
  State<ChatHomePage> createState() => _ChatHomePageState();
}

class _ChatHomePageState extends State<ChatHomePage> {
  ScrollController scrollController = ScrollController();

  late PusherConfig pusherConfig;
ChatRoomEntity ?chatRoomEntity;
 int? currentUser;

Future<void> getUserRoomID()async{
  final sharedPreferences = await SharedPreferences.getInstance();
  setState(() {
    currentUser = sharedPreferences.getInt('userID');

  });

}
  initilizeRoom(roomID) async {
    pusherConfig = PusherConfig();
try{
    pusherConfig.initPusher(
      onEvent,
      roomId: roomID,
    );}catch(e){
  log('when init pusher : $e');
  setState(() {
    statusConnect = false;
  });
}
  }

  animateListToTheEnd({int time = 500}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.animateTo(
        scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: time),
        curve: Curves.easeInOut,
      );
    });
  }
bool  statusConnect = true;
  void onEvent(PusherEvent event) {
    log("event came: ${event.data}");
    try {
      log('event name : ${event.eventName}');
      if (event.eventName == r"MessageSent") {
        log("here");
        MessageEntity? message;
        log('event data : ${event.data}');
        message = Message.fromJson(jsonDecode(event.data)["message"]);

        chatRoomEntity!.chatRoomDetails!.messages!.add(message);


      }

      setState(() {});
      animateListToTheEnd();
    } catch (e) {
      log('event error : $e');
      statusConnect = false;
      setState(() {

      });
    }
  }

  @override
  void initState() {
    super.initState();
    getUserRoomID();
  }

  @override
  void dispose() {
    pusherConfig.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xffF5F9FF),
        appBar: AppBar(
          backgroundColor: AppColors.fourthColor,
          title: const Text("غرفة الدردشة",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          leading: IconButton(
              onPressed: () {
                pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new_sharp,
                color: Colors.white,
              )),
        ),
        body: (statusConnect)? BlocProvider(create: (_) {
          return GetChatRoomBloc(useCase: GetChatRoomUseCase(repository:
          ChatRepositoryImpl(remoteDataSource: ChatRemoteDataSourceWithDio(dio: Dio()))))..add(GetChatRoom());
        },child: BlocConsumer<GetChatRoomBloc, GetChatRoomState>(
          listener: (context, state) {
            if (state is GetChatRoomSuccess) {
              chatRoomEntity = state.entity;
              log('room id before init ${chatRoomEntity!.chatRoomDetails!.id}');
              log('init result : ${  initilizeRoom(chatRoomEntity!.chatRoomDetails!.id)}');
              animateListToTheEnd();
            }
          },
          builder: (context, state) {
            if (state is GetChatRoomLoading) {
              return  const Center(child: CircularProgressIndicator(color: AppColors.accent,),);
            }

            if (state is GetChatRoomSuccess) {
              log("i am here");
              return MessagesListComponent(
                scrollController: scrollController,
                currentUser: currentUser!,
                chatDetailsEntity: chatRoomEntity,);
            }
            return const Text('error ');
          },
        ),

        ):
            Center(child: TextButton(
              style: TextButton.styleFrom(backgroundColor: AppColors.primary,
              fixedSize: Size(100.w, 30.h)),
              onPressed: (){
              statusConnect = true;
            },child: Text('إعادة الإتصال'),),)
    );
  }

}
