import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/has_request_entity.dart';
import '../../../../domain/use_cases/has_request_use_case.dart';

part 'has_request_event.dart';
part 'has_request_state.dart';

class HasRequestBloc extends Bloc<HasRequestEvent, HasRequestState> {
  final HasRequestUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  HasRequestBloc({required this.useCase}) : super(HasRequestInitial()) {
    on<HasRequestEvent>((event, emit) async{
      if(event is HasRequest){
        emit(HasRequestLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(HasRequestFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(HasRequestSuccess(entity: success));
        });
      }
    });
  }
}

