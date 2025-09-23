import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/contact_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/send_contact_use_case.dart';

part 'send_contact_event.dart';
part 'send_contact_state.dart';

class SendContactBloc extends Bloc<SendContactEvent, SendContactState> {
  final SendContactUseCase useCase;
  ContactParam param = ContactParam.newParam();
  FailureSwitch failureSwitch = FailureSwitch();
  SendContactBloc({required this.useCase}) : super(SendContactInitial()) {
    on<SendContactEvent>((event, emit) async{
      if(event is SendContact){
        emit(SendContactLoading());
        final response = await useCase.call(param);
        response.fold((failure){
          emit(SendContactFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(SendContactSuccess(message: 'success'));
        });
      }
    });
  }
}