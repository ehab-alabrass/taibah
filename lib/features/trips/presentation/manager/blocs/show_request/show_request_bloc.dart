import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/show_request_entity.dart';
import '../../../../domain/use_cases/show_request_use_case.dart';

part 'show_request_event.dart';
part 'show_request_state.dart';

class ShowRequestBloc extends Bloc<ShowRequestEvent, ShowRequestState> {
  final ShowRequestUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  ShowRequestBloc({required this.useCase}) : super(ShowRequestInitial()) {
    on<ShowRequestEvent>((event, emit) async{
      if(event is ShowRequest){
        emit(ShowRequestLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(ShowRequestFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(ShowRequestSuccess(entity: success));
        });
      }
    });
  }
}

