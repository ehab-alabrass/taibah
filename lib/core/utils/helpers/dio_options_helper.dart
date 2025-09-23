import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:taibah/core/utils/constanst/headers.dart';

class DioOptionsHelper{

  // static Options options = Options(
  //
  //   headers: HeadersApi.headers(),
  //
  //
  // responseType: ResponseType.json,
  // validateStatus: (statusCode) {
  // if (statusCode == null) {
  // log("status code null");
  // return false;
  // }
  // if (statusCode == 422) {
  // log("status code 422"); // your http status code
  // return true;
  // }
  // if (statusCode == 404) {
  // log("status code 404"); // your http status code
  // return true;
  // }
  // if (statusCode == 401) {
  // log("status code 401"); // your http status code
  // return true;
  // }
  // if (statusCode == 500) {
  // log("status code 500"); // your http status code
  // return true;
  // }
  // if (statusCode == 403) {
  // log("status code 403"); // your http status code
  // return true;
  // }
  // if(statusCode>=200&&statusCode<=300)
  // {
  //   log("status code 200=>300");
  //   return statusCode >= 200 && statusCode < 300;
  // }
  // else {
  // log('status code : $statusCode');
  // return true;
  // }
  // },
  // )
  // ;
  // static Options optionsFormData = Options(
  //   headers: HeadersApi.headersFormData(),
  //
  //
  //   responseType: ResponseType.json,
  //   validateStatus: (statusCode) {
  //     if (statusCode == null) {
  //       log("status code null");
  //       return false;
  //     }
  //     if (statusCode == 422) {
  //       log("status code 422"); // your http status code
  //       return true;
  //     }
  //     if (statusCode == 404) {
  //       log("status code 404"); // your http status code
  //       return true;
  //     }
  //     if (statusCode == 401) {
  //       log("status code 401"); // your http status code
  //       return true;
  //     }
  //     if (statusCode == 500) {
  //       log("status code 500"); // your http status code
  //       return true;
  //     }
  //     if (statusCode == 403) {
  //       log("status code 403"); // your http status code
  //       return true;
  //     }
  //     if(statusCode>=200&&statusCode<=300)
  //     {
  //       log("status code 200=>300");
  //       return statusCode >= 200 && statusCode < 300;
  //     }
  //     else {
  //       log('status code : $statusCode');
  //       return true;
  //     }
  //   },
  // )
  // ;

 static Options getOptions(String ? token){
    return Options(

      headers: HeadersApi.headersWithToken(token),


      responseType: ResponseType.json,
      validateStatus: (statusCode) {
        if (statusCode == null) {
          log("status code null");
          return false;
        }
        if (statusCode == 422) {
          log("status code 422"); // your http status code
          return true;
        }
        if (statusCode == 404) {
          log("status code 404"); // your http status code
          return true;
        }
        if (statusCode == 401) {
          log("status code 401"); // your http status code
          return true;
        }
        if (statusCode == 500) {
          log("status code 500"); // your http status code
          return true;
        }
        if (statusCode == 403) {
          log("status code 403"); // your http status code
          return true;
        }
        if(statusCode>=200&&statusCode<=300)
        {
          log("status code 200=>300");
          return statusCode >= 200 && statusCode < 300;
        }
        else {
          log('status code : $statusCode');
          return true;
        }
      },
    );
  }

  static Options getOptionsFormData(String ? token){
    return Options(
      headers: HeadersApi.headersWithToken(token),


      responseType: ResponseType.json,
      validateStatus: (statusCode) {
        if (statusCode == null) {
          log("status code null");
          return false;
        }
        if (statusCode == 422) {
          log("status code 422"); // your http status code
          return true;
        }
        if (statusCode == 404) {
          log("status code 404"); // your http status code
          return true;
        }
        if (statusCode == 401) {
          log("status code 401"); // your http status code
          return true;
        }
        if (statusCode == 500) {
          log("status code 500"); // your http status code
          return true;
        }
        if (statusCode == 403) {
          log("status code 403"); // your http status code
          return true;
        }
        if(statusCode>=200&&statusCode<=300)
        {
          log("status code 200=>300");
          return statusCode >= 200 && statusCode < 300;
        }
        else {
          log('status code : $statusCode');
          return true;
        }
      },
    );
  }
}