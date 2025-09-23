import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/params/location_param.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/guide_location_model.dart';
import '../../models/users_locations_model.dart';

abstract class LocationRemoteDataSource {
Future<GuideLocationModel> getGuideLocation();
Future<UsersLocationsModel> getUsersLocations();
Future<Unit> updateUserLocation(LocationParam param);
Future<Unit> updateGuideLocation(LocationParam param);
}

class LocationRemoteDataSourceWithDio extends LocationRemoteDataSource{
  final Dio dio;

  LocationRemoteDataSourceWithDio({required this.dio});
  @override
  Future<GuideLocationModel> getGuideLocation() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final USER_ID = sharedPreferences.getInt('userID');
    final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.guideLocationGetApiKey}/$USER_ID',
    options: DioOptionsHelper.getOptions(TOKEN)
    );
    log('response of guide location ${response.data}');
    if(response.statusCode==200){
      return GuideLocationModel.fromJson(response.data);
    }else{
      throw ServerException();
    }
  }

  @override
  Future<UsersLocationsModel> getUsersLocations() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final USER_ID = sharedPreferences.getInt('userID');
    final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.usersLocationsGetApiKey}/$USER_ID',
        options: DioOptionsHelper.getOptions(TOKEN)
    );
    log('response of guide location ${response.data}');
    if(response.statusCode==200){
      return UsersLocationsModel.fromJson(response.data);
    }else{
      throw ServerException();
    }
  }

  @override
  Future<Unit> updateGuideLocation(LocationParam param)async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final data = await param.toJsonGuide();
    final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.locationUpdateGuideApiKey}',
        options: DioOptionsHelper.getOptions(TOKEN),
        data: data
    );
    log('response of update guide location ${response.data}');
    if(response.statusCode==200){
      return Future.value(unit);
    }else{
      throw ServerException();
    }
  }

  @override
  Future<Unit> updateUserLocation(LocationParam param) async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final data = await param.toJsonUser();
    final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.locationUpdateUserApiKey}',
        options: DioOptionsHelper.getOptions(TOKEN),
      data: data
    );
    log('response of update user location ${response.data}');
    if(response.statusCode==200){
      return Future.value(unit);
    }else{
      throw ServerException();
    }
  }

  
  
}