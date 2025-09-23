import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/params/task_param.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/guide_tasks_model.dart';
import '../../models/user_tasks_model.dart';

abstract class TaskRemoteDataSource{
  Future<Unit> addTask(TaskParam param);
  Future<Unit> doneTask(int taskID);
  Future<UserTasksModel> getUserTasks();
  Future<GuideTasksModel> getGuideTasks();
}

class TaskRemoteDataSourceWithDio extends TaskRemoteDataSource{
  final Dio dio;

  TaskRemoteDataSourceWithDio({required this.dio});
  @override
  Future<Unit> addTask(TaskParam param) async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =  sharedPreferences.getInt('userID');


    try{
      final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.taskAddApiKey}/$USER_ID',
      data: param.toJson(),
      options: DioOptionsHelper.getOptions(TOKEN));
      log('response of add task : ${response.data}');
      if(response.statusCode == 200){
        log('response of add task : ${response.data}');
        return Future.value(unit);
      }else{
        log('response of add task : ${response.data}');
        throw ServerException();
      }
    }catch (e){
      log('add taks error catch $e');
      throw UnExpectedException();
    }
  }

  @override
  Future<Unit> doneTask(int taskID)async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =  sharedPreferences.getInt('userID');

    try{
      final response = await dio.post('${ApiConstants.baseUrl}${ApiConstants.taskDoneApiKey}/$USER_ID/$taskID',
          options: DioOptionsHelper.getOptions(TOKEN));
      if(response.statusCode == 200){
        return Future.value(unit);
      }else{
        throw ServerException();
      }
    }catch (e){
      throw UnExpectedException();
    }
  }

  @override
  Future<GuideTasksModel> getGuideTasks() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =  sharedPreferences.getInt('userID');

    try{
      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.tasksGuideGetApiKey}/$USER_ID',

          options: DioOptionsHelper.getOptions(TOKEN));
      if(response.statusCode == 200){
        return GuideTasksModel.fromJson(response.data);
      }else{
        throw ServerException();
      }
    }catch (e){
      throw UnExpectedException();
    }
  }

  @override
  Future<UserTasksModel> getUserTasks() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =  sharedPreferences.getInt('userID');

    try{
      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.tasksUserGetApiKey}/$USER_ID',

          options: DioOptionsHelper.getOptions(TOKEN));
      if(response.statusCode == 200){
        log('response of get tasks user : ${response.data}');

        return UserTasksModel.fromJson(response.data);
      }else{
        log('response of get tasks user : ${response.data}');
        throw ServerException();
      }
    }catch (e){
      log('response of get tasks user : $e');
      throw UnExpectedException();
    }
  }


  
}