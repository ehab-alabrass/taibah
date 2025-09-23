import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/errors/exceptions.dart';
import '../../../../../core/utils/constanst/api_constants.dart';
import '../../../../../core/utils/helpers/dio_options_helper.dart';
import '../../models/questions_model.dart';

abstract class QuestionRemoteDataSource{
Future<QuestionsModel> getQuestions();

}
class QuestionRemoteDataSourceWithDio extends QuestionRemoteDataSource{
  final Dio dio;

  QuestionRemoteDataSourceWithDio({required this.dio});
  @override
  Future<QuestionsModel> getQuestions()async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
    try{
      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.questionsGetApiKey}',
          options: DioOptionsHelper.getOptions(TOKEN));
      log('response of ger questions : ${response.data}');
      if(response.statusCode==200){
        return QuestionsModel.fromJson(response.data);}
      else{
        throw ServerException();
      }}catch (e){
      throw UnExpectedException();
    }
  }

}