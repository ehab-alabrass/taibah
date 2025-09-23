import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/office_model.dart';
import '../../models/offices_model.dart';

abstract class OfficeRemoteDataSource{
  Future<OfficesModel> getOffices();
  Future<OfficeModel> showOffice(int id);
}

class OfficeRemoteDataSourceWithDio extends OfficeRemoteDataSource{
  final Dio dio;

  OfficeRemoteDataSourceWithDio({required this.dio});
  @override
  Future<OfficesModel> getOffices() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    try{
   final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.officesGetApiKey}',options: DioOptionsHelper.getOptions(TOKEN));
   if(response.statusCode! >= 200 && response.statusCode!<=300){
     return OfficesModel.fromJson(response.data);
   }else{
     throw ServerException();
   }
    }catch(e){
      log(e.toString());
    throw InternetException();
    }

  }

  @override
  Future<OfficeModel> showOffice(int id)async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.officeShowApiKey}',options: DioOptionsHelper.getOptions(TOKEN));
    if(response.statusCode ==200){
      return OfficeModel.fromJson(response.data);
    }else{
      throw ServerException();
    }
  }

}