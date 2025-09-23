import 'dart:convert';
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/params/message_param.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/chat_room_model.dart';

abstract class ChatRemoteDataSource{
  Future<ChatRoomModel> getChatRoom();
  Future<Unit> sendMessage(MessageParam param);
}

class ChatRemoteDataSourceWithDio extends ChatRemoteDataSource{

 final Dio dio;

  ChatRemoteDataSourceWithDio({required this.dio});
  @override
  Future<ChatRoomModel> getChatRoom() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =   sharedPreferences.getInt('userID');
    try{
      final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.chatRoomGetApiKey}/$USER_ID',
      options: DioOptionsHelper.getOptions(TOKEN)
      );
      log('response of room details : ${response.data}');
      if(response.statusCode==200){
        return ChatRoomModel.fromJson(response.data);

      }else{
        throw ServerException();
      }
    }catch(e){
      throw UnExpectedException();
    }

  }

  @override
  Future<Unit> sendMessage(MessageParam param) async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    // final ROOM_ID = await  sharedPreferences.getInt('roomID');
    try{
      final data = await param.toJson();
      log('param data : ${jsonEncode(data)}');
      final response = await dio.post('${ApiConstants.baseUrl}send/message',
          options: DioOptionsHelper.getOptions(TOKEN),
        data: data
      );
      log('response of send message : ${response.data}');
      if(response.statusCode! >= 200||response.statusCode! <=300){
        return Future.value(unit);

      }else{
        throw ServerException();
      }
    }catch(e){
      log('un expicted when send message');
      throw UnExpectedException();
    }
  }

}