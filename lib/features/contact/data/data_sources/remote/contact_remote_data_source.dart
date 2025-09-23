import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/params/contact_param.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

abstract class ContactRemoteDataSource{
Future<Unit> sendContact(ContactParam param);
}

class ContactRemoteDataSourceWithDio extends ContactRemoteDataSource{
  final Dio dio;

  ContactRemoteDataSourceWithDio({required this.dio});
  @override
  Future<Unit> sendContact(ContactParam param)async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    try{
      final data = await param.toJson();
      final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.contactStoreApiKey}',
      options: DioOptionsHelper.getOptions(TOKEN),
        data: data
      );
      log('response of send contact : ${response.data}');
      if(response.statusCode==200){
        return Future.value(unit);
      }else{
        throw ServerException();
      }

    }catch (e){
      throw UnExpectedException();
    }

  }

}