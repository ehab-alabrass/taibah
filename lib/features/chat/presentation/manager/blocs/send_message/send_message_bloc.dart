import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/message_param.dart';
import 'package:taibah/core/params/message_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/send_message_use_case.dart';

part 'send_message_event.dart';
part 'send_message_state.dart';

class SendMessageBloc extends Bloc<SendMessageEvent, SendMessageState> {
  final SendMessageUseCase useCase;
  MessageParam param = MessageParam.newParam();
  FailureSwitch failureSwitch = FailureSwitch();
  SendMessageBloc({required this.useCase}) : super(SendMessageInitial()) {
    on<SendMessageEvent>((event, emit) async {
      if (event is SendMessage) {
        emit(SendMessageLoading());

        final response = await useCase.call(param);

        response.fold((failure) {
          emit(SendMessageFailed(message: failureSwitch.mapErrorMessage(failure)));
        },
                (success) {


              emit(SendMessageSuccess(message: 'success'));
            });
      }
    });
  }
}

