import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/params/rating_param.dart';
import '../../../../../../core/params/request_param.dart';
import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/rate_trip_use_case.dart';

part 'rate_trip_event.dart';
part 'rate_trip_state.dart';

class RateTripBloc extends Bloc<RateTripEvent, RateTripState> {
  final RateTripUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
RatingParam param = RatingParam.newParam();
  RateTripBloc({required this.useCase}) : super(RateTripInitial()) {
    on<RateTripEvent>((event, emit) async{
      if(event is RateTrip){
        emit(RateTripLoading());
        final response = await useCase.call(param,event.id);
        response.fold((failure){
          emit(RateTripFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(RateTripSuccess(message: 'success'));
        });
      }
    });
  }
}
