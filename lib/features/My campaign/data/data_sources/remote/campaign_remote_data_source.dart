import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

import '../../models/guide_campaign_model.dart';
import '../../models/is_guide_model.dart';

abstract class CampaignRemoteDataSource{
  Future<IsGuideModel> isGuide();
  Future<GuideCampaignModel> getGuideCampaign();
  
}

class CampaignRemoteDataSourceWithDio extends CampaignRemoteDataSource{
  final Dio dio;

  CampaignRemoteDataSourceWithDio({required this.dio});
  @override
  Future<IsGuideModel> isGuide()async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =  sharedPreferences.getInt('userID');
    try{
      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.isGuideGetApiKey}/$USER_ID',
      options: DioOptionsHelper.getOptions(TOKEN));
      if(response.statusCode == 200) {
        log('response of is guide success: ${response.data}');
        return IsGuideModel.fromJson(response.data);
      }else{
        log('response of is guide failed: ${response.data}');
        throw ServerException();

      }
    }catch(e){
      log('response of is Guide catch error : $e');
      throw UnExpectedException();
    }
  }

  @override
  Future<GuideCampaignModel> getGuideCampaign() async{
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');

    try{
      final response = await dio.get('${ApiConstants.baseUrl}${ApiConstants.guideCampaignGetApiKey}',
          options: DioOptionsHelper.getOptions(TOKEN));
      if(response.statusCode == 200) {
        log('response of guide campaign success: ${response.data}');
        return GuideCampaignModel.fromJson(response.data);
      }else{
        log('response of guide campagin failed: ${response.data}');
        throw ServerException();

      }
    }catch(e){
      log('response of Guide campaign catch error : $e');
      throw UnExpectedException();
    }
  }
  
}