import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../main.dart';

class HeadersApi {


//   static Map<String,String> headers (){
// log('token in header : $token');
//     return {
//       'Accept':'application/json',
//       // 'Content-Type':'application/json',
//       'Authorization':'Bearer $token'
//     };
//   }
  static Map<String,String> headersWithToken (String?token2){
    log('token in header : $token2');
    return {
      'Accept':'application/json',
      // 'Content-Type':'application/json',
      'Authorization':'Bearer $token2'
    };
  }
  // static Map<String,String> headersFormData (){
  //
  //   return {
  //   'Content-Type': 'multipart/form-data',
  //     'Authorization':'Bearer $token'
  //   };
  // }
  static Map<String,String> headersFormDataWithToken (String?token2){

    return {
      'Content-Type': 'multipart/form-data',
      'Authorization':'Bearer $token2'
    };
  }

}