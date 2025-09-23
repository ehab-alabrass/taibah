import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/features/trips/domain/entities/show_trip_entity.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/show_trip_use_case.dart';

part 'show_trip_event.dart';
part 'show_trip_state.dart';

class ShowTripBloc extends Bloc<ShowTripEvent, ShowTripState> {
  final ShowTripUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  ShowTripBloc({required this.useCase}) : super(ShowTripInitial()) {
    on<ShowTripEvent>((event, emit) async{
      if(event is ShowTrip){
        emit(ShowTripLoading());
        final response = await useCase.call(event.id);
        response.fold((failure){
          emit(ShowTripFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(ShowTripSuccess(entity: success));
        });
      }
    });
  }
}
