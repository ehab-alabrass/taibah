import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/params/contact_param.dart';
import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/pay_use_case.dart';

part 'pay_event.dart';
part 'pay_state.dart';

class PayBloc extends Bloc<PayEvent, PayState> {
  final PayUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  PayBloc({required this.useCase}) : super(PayInitial()) {
    on<PayEvent>((event, emit) async{
      if(event is Pay){
        emit(PayLoading());
        final response = await useCase.call(event.amount,event.currency,event.requestID);
        response.fold((failure){
          emit(PayFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(PaySuccess(message: 'success'));
        });
      }
    });
  }
}