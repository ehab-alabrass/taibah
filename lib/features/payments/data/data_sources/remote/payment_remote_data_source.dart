
import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taibah/core/errors/exceptions.dart';
import 'package:taibah/core/utils/constanst/api_constants.dart';
import 'package:taibah/core/utils/constanst/constants.dart';
import 'package:taibah/core/utils/helpers/dio_options_helper.dart';

abstract class PaymentRemoteDataSource{
  Future<Unit> makePayment(int amount,String currency,int requestID);
  Future<String?> createPaymentIntent(int amount,String currency);
}
class PaymentRemoteDataSourceWithDio extends PaymentRemoteDataSource{
  final Dio dio;

  PaymentRemoteDataSourceWithDio({required this.dio});
  @override
  Future<String?> createPaymentIntent(int amount, String currency) async{
    Map<String,dynamic> data = {
      'amount':amount*100,
      'currency':currency
    };
    try{
      final response = await dio.post('https://api.stripe.com/v1/payment_intents',data: data,
      options: Options(
        contentType: Headers.formUrlEncodedContentType,
        headers: {
          'Authorization':'Bearer $stripeSecretKey',
          'Content-Type':'application/x-www-form-urlencoded'
        }
      )
      );
      if(response.data !=null){
        log('${ response.data['client_secret']}');
        log('response of pay : ${response.data}');

        return response.data['client_secret'];
      }else{
        log('response of pay : ${response.data}');
        throw ServerException();
      }
    }catch(e){
      log('response of pay : ${e}');

      throw UnExpectedException();
    }
  }

  @override
  Future<Unit> makePayment(int amount,String currency,int requestID)async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final TOKEN =   sharedPreferences.getString('token');
    final USER_ID =  sharedPreferences.getInt('userID');
    try{
String? paymentIntentClientSecret =await  createPaymentIntent(amount, currency);
if(paymentIntentClientSecret == null) {
  log('response of secrete key : $paymentIntentClientSecret');
  return Future.value(unit);
}
log('response of secrete key : $paymentIntentClientSecret');
await Stripe.instance.initPaymentSheet(paymentSheetParameters: SetupPaymentSheetParameters(
  paymentIntentClientSecret: paymentIntentClientSecret,
  merchantDisplayName: 'Saffa',


));

await Stripe.instance.presentPaymentSheet();
log('done await present');


try{
  final response = await dio.post('${ApiConstants.baseUrl}pay/$requestID/$USER_ID',options: DioOptionsHelper.getOptions(TOKEN));
  log('response of payment after pay : ${response.data}');
  return Future.value(unit);
}

catch(e){
  log('error payment : $e');
}
await Stripe.instance.confirmPaymentSheetPayment();
log('done await confirm');
return Future.value(unit);
    }catch(e){
      throw UnExpectedException();
    }
  }

}