import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/request_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/send_request_use_case.dart';

part 'send_request_event.dart';
part 'send_request_state.dart';

class SendRequestBloc extends Bloc<SendRequestEvent, SendRequestState> {
  final SendRequestUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  RequestParam param = RequestParam.newParam();
  SendRequestBloc({required this.useCase}) : super(SendRequestInitial()) {
    on<SendRequestEvent>((event, emit) async{
      if(event is SendRequest){
        emit(SendRequestLoading());
        final response = await useCase.call(param,event.id,event.transportId,
        event.hotelMakkahID,event.hotelMadinahID
        );
        response.fold((failure){
          emit(SendRequestFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(SendRequestSuccess(message: 'success'));
        });
      }
    });
  }
}
