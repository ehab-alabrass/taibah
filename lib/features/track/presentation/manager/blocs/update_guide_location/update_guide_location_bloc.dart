import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/location_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/update_guide_location_use_case.dart';

part 'update_guide_location_event.dart';
part 'update_guide_location_state.dart';

class UpdateGuideLocationBloc extends Bloc<UpdateGuideLocationEvent, UpdateGuideLocationState> {
  final UpdateGuideLocationUseCase useCase;
  final FailureSwitch failureSwitch = FailureSwitch();
  UpdateGuideLocationBloc({required this.useCase}) : super(UpdateGuideLocationInitial()) {
    on<UpdateGuideLocationEvent>((event, emit) async{
      if(event is UpdateGuideLocation){
        emit(UpdateGuideLocationLoading());
        final response = await useCase.call(event.param);
        response.fold((failure){
          emit(UpdateGuideLocationFailed(message: failureSwitch.mapErrorMessage(failure)));
        }
            , (success){
              emit(UpdateGuideLocationSuccess());
            });
      }
    });
  }
}