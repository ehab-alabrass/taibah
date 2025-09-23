import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/errors/failures.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';
import 'package:taibah/features/auth/data/models/auth_model.dart';

import '../../../../../core/params/auth_param.dart';

abstract class AuthRemoteDataSource {
  Future<AuthModel> register(AuthParam param);
  Future<AuthModel> login(AuthParam param);
  Future<Unit> logout();
  Future<Unit> refresh();
}

class AuthRemoteDataSourceWithDio extends AuthRemoteDataSource {
  final Dio dio;

  AuthRemoteDataSourceWithDio({required this.dio});
  @override
  Future<AuthModel> login(AuthParam param) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    try{
    final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.loginApiKey}',
        options: DioOptionsHelper.getOptions(TOKEN),
        data: param.toJsonLogin());
    log('response of login : ${response.data}');
    if (response.statusCode == 200) {
      return AuthModel.fromJson(response.data);
    } else {
      throw ServerException();
    }}catch(e){
      throw UnExpectedException();
    }
  }

  @override
  Future<Unit> logout() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.logoutApiKey}',options: DioOptionsHelper.getOptions(TOKEN));
    log('response of logout : ${response.data}');
    if(response . statusCode == 200){
      return Future.value(unit);
    }else {
      throw ServerException();
    }

  }

  @override
  Future<Unit> refresh() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.refreshApiKey}',
        options: DioOptionsHelper.getOptions(TOKEN));
    log('response of refresh : ${response.data}');
    if(response . statusCode == 200){
      return Future.value(unit);
    }else {
      throw ServerException();
    }

  }

  @override
  Future<AuthModel> register(AuthParam param)async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    final data = await param.toJsonRegister();
    try{
    final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.registerApiKey}',
        options: DioOptionsHelper.getOptions(TOKEN),
        data: data);
    log('response of register : ${response.data}');
    if (response.statusCode == 200) {
      return AuthModel.fromJson(response.data);
    } else {
      throw ServerException();
    }}catch(e){
      throw UnExpectedException();
    }
  }
}
