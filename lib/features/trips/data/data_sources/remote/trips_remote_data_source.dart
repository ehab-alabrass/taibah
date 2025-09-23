
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';
import 'package:taibah/features/trips/data/models/guide_trip_model.dart';
import 'package:taibah/features/trips/data/models/show_trip_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../core/params/rating_param.dart';
import '../../models/trips_model.dart';

abstract class TripsRemoteDataSource {
  Future<TripsModel> getTrips();
  Future<ShowTripModel> showTrip(int id);
  Future<Unit> rateTrip(RatingParam param ,int id);
  Future<Unit> rateGuide(RatingParam param ,int id);
  Future<TripGuideModel> showGuideTrip();

}

class TripsRemoteDataSourceWithDio extends TripsRemoteDataSource {
  final Dio dio;

  TripsRemoteDataSourceWithDio({required this.dio});


  @override
  Future<TripsModel> getTrips() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    try{
    final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.tripsGetApiKey}',
        options: DioOptionsHelper.getOptions(TOKEN));
    if (response.statusCode == 200) {
      return TripsModel.fromJson(response.data);
    } else {
      throw ServerException();
    }}catch(e){
      log('catch error in get trip : $e');
      throw InternetException();
    }
  }

  @override
  Future<ShowTripModel> showTrip(int id) async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
 final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.tripShowApiKey}/$id',
 options: DioOptionsHelper.getOptions(TOKEN));
 log('response of show trip : ${response.data}');
 if(response . statusCode ==200){
   return ShowTripModel.fromJson(response.data);
 }else{
   throw ServerException();
 }
  }

  @override
  Future<Unit> rateGuide(RatingParam param, int id) async{
    final data = await param.toJsonGuide(id);

    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.rateGuideApiKey}/$id',
        options: DioOptionsHelper.getOptions(TOKEN),
    data: data
    );
    log('response of rate guide : ${response.data}');
    if(response . statusCode ==200){
      return Future.value(unit);
    }else{
      throw ServerException();
    }
  }

  @override
  Future<Unit> rateTrip(RatingParam param, int id) async{
    final data = await param.toJsonTrip(id);

    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.rateTripApiKey}/$id',
        options: DioOptionsHelper.getOptions(TOKEN),
        data: data
    );
    log('response of rate trip : ${response.data}');
    if(response . statusCode ==200){
      return Future.value(unit);
    }else{
      throw ServerException();
    }

  }

  @override
  Future<TripGuideModel> showGuideTrip()async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.guideTripShow}',
        options: DioOptionsHelper.getOptions(TOKEN),

    );
    log('response of show guide trip : ${response.data}');
    if(response . statusCode ==200){
      return TripGuideModel.fromJson(response.data);
    }else{
      throw ServerException();
    }

  }


}
