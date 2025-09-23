import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/params/request_param.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/has_request_model.dart';
import '../../models/show_request_model.dart';

abstract class RequestRemoteDataSource{
  Future<Unit> sendRequest(RequestParam param,int tripID,int transportId,int hotelMakkahID,int hotelMadinahID);
  Future<ShowRequestModel> showRequest();
  Future<HasRequestModel> hasRequest();
}

class RequestRemoteDataSourceWithDio extends RequestRemoteDataSource{
  final Dio dio;

  RequestRemoteDataSourceWithDio({required this.dio});
  @override
  Future<Unit> sendRequest(RequestParam param,int tripID,int transportId,int hotelMakkahID,int hotelMadinahID) async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
   try{
     final formData = await param.toJson(tripID,transportId,hotelMakkahID,hotelMadinahID);
     log('form data : ${formData.fields}');

     final response = await dio.post('${ApiConstants.baseUrl}add/request',
     options: DioOptionsHelper.getOptionsFormData(TOKEN),
       data: formData
     );
     log('response of send request : ${response.data}');
     if(response.statusCode ==200){
       sharedPreferences.setString('campaign','sent');
     return Future.value(unit);
     }else{
       throw ServerException();
     }
   }catch(e){
     log('error send request : $e');
     throw UnExpectedException();
   }
  }

  @override
  Future<ShowRequestModel> showRequest()async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID = sharedPreferences.getInt('userID');
    try{

      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.requestShowApiKey}/$USER_ID',
          options: DioOptionsHelper.getOptions(TOKEN),

      );
      log('response of get request : ${response.data}');
      if(response.statusCode ==200){
        if(response.data['request']['is_paid']==1){
        sharedPreferences.setString('campaign','accept');
        }
        return ShowRequestModel.fromJson(response.data);
      }else{
        throw ServerException();
      }
    }catch(e){
      log('error get request : $e');
      throw UnExpectedException();
    }
  }

  @override
  Future<HasRequestModel> hasRequest() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID = sharedPreferences.getInt('userID');
    try{

      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.requestHasApiKey}/$USER_ID',
        options: DioOptionsHelper.getOptions(TOKEN),

      );
      log('response of has request : ${response.data}');
      if(response.statusCode ==200){

        return HasRequestModel.fromJson(response.data);
      }else{
        throw ServerException();
      }
    }catch(e){
      log('error get request : $e');
      throw UnExpectedException();
    }
  }

}