import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/utils/helpers/failure_switch.dart';
import 'package:taibah/features/trips/domain/entities/trips_entity.dart';

import '../../../../domain/use_cases/get_trips_use_case.dart';

part 'get_trips_event.dart';
part 'get_trips_state.dart';

class GetTripsBloc extends Bloc<GetTripsEvent, GetTripsState> {
  final GetTripsUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetTripsBloc({required this.useCase}) : super(GetTripsInitial()) {
    on<GetTripsEvent>((event, emit) async{
      if(event is GetTrips){
        emit(GetTripsLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetTripsFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetTripsSuccess(entity: success));
        });
      }
    });
  }
}
