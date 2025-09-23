import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/videos_model.dart';

abstract class VideosRemoteDataSource{
  Future<VideosModel> getVideos();


}

class VideosRemoteDataSourceWithDio extends VideosRemoteDataSource{
  final Dio dio;

  VideosRemoteDataSourceWithDio({required this.dio});
  @override
  Future<VideosModel> getVideos() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN = await  sharedPreferences.getString('token');
   try {
     final response = await dio.get(
         '${ApiConstants.baseUrl}${ApiConstants.videosGetApiKey}',options: DioOptionsHelper.getOptions(TOKEN));
     if(response.statusCode!>=200&&response.statusCode!<=300){
       return VideosModel.fromJson(response.data);
     }else{
       throw  ServerException();
     }
   }catch (e){
     throw InternetException();
   }
  }



}