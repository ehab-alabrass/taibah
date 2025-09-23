import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/location_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/update_user_location_use_case.dart';

part 'update_user_location_event.dart';
part 'update_user_location_state.dart';

class UpdateUserLocationBloc extends Bloc<UpdateUserLocationEvent, UpdateUserLocationState> {
  final UpdateUserLocationUseCase useCase;
  final FailureSwitch failureSwitch = FailureSwitch();
  UpdateUserLocationBloc({required this.useCase}) : super(UpdateUserLocationInitial()) {
    on<UpdateUserLocationEvent>((event, emit) async{
      if(event is UpdateUserLocation){
        emit(UpdateUserLocationLoading());
        final response = await useCase.call(event.param);
        response.fold((failure){
          emit(UpdateUserLocationFailed(message: failureSwitch.mapErrorMessage(failure)));
        }
            , (success){
              emit(UpdateUserLocationSuccess());
            });
      }
    });
  }
}