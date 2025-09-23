import 'dart:developer';

import 'package:taibah/core/utils/constanst/failure_constants.dart';

import '../../errors/failures.dart';

class FailureSwitch{
  String mapErrorMessage(Failure failure) {
    switch (failure.runtimeType) {
      case const (ServerFailure):
        log("server : ${failure.toString()}");
        return FailureConstants.SERVER_FAILURE_MESSAGE;
      case const (LocalStoreFailure):
        log("local storage : ${failure.toString()}");
        return FailureConstants.LOCAL_STORE_FAILURE_MESSAGE;
      case const (InternetFailure):
        log("internet connect : ${failure.toString()}");
        return FailureConstants.INTERNET_CONNECT_FAILURE_MESSAGE;
      default:
        log("Un Expected : ${failure.runtimeType.toString()}");
        return FailureConstants.UNEXPICTED_FAILURE_MESSAGE;
    }
  }
}