import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/prayers_model.dart';

abstract class PrayerRemoteDataSource{
Future<PrayersModel> getPrayers();
}
class PrayerRemoteDataSourceWithDio extends PrayerRemoteDataSource{
final Dio dio;

  PrayerRemoteDataSourceWithDio({required this.dio});

  @override
  Future<PrayersModel> getPrayers() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    try{
      log('start get prayers');
   final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.prayersGetApiKey}',
       options: DioOptionsHelper.getOptions(TOKEN));
   log('response of ger prayers : ${response.data}');
   if(response.statusCode==200){
     // final data = response.data;
     // final responseJson = jsonDecode(data);
     // log('response of ger prayers : $re');
   return PrayersModel.fromJson(response.data);}
   else{
     throw ServerException();
   }}on DioException catch (e){
      log('$e');
      throw UnExpectedException();
    }
  }
}
