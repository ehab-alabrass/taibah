import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/rating_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/rate_guide_use_case.dart';

part 'rate_guide_event.dart';
part 'rate_guide_state.dart';

class RateGuideBloc extends Bloc<RateGuideEvent, RateGuideState> {
  final RateGuideUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  RatingParam param = RatingParam.newParam();
  RateGuideBloc({required this.useCase}) : super(RateGuideInitial()) {
    on<RateGuideEvent>((event, emit) async{
      if(event is RateGuide){
        emit(RateGuideLoading());
        final response = await useCase.call(param,event.id);
        response.fold((failure){
          emit(RateGuideFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(RateGuideSuccess(message: 'success'));
        });
      }
    });
  }
}
