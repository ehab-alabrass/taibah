import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/utils/helpers/failure_switch.dart';
import 'package:taibah/features/track/domain/entities/guide_location_entity.dart';

import '../../../../domain/use_cases/get_guide_location_use_case.dart';

part 'get_guide_location_event.dart';
part 'get_guide_location_state.dart';

class GetGuideLocationBloc extends Bloc<GetGuideLocationEvent, GetGuideLocationState> {
  final GetGuideLocationUseCase useCase;
  final FailureSwitch failureSwitch = FailureSwitch();

  GetGuideLocationBloc({required this.useCase}) : super(GetGuideLocationInitial()) {
    on<GetGuideLocationEvent>((event, emit) async{
      if(event is GetGuideLocation){
        emit(GetGuideLocationLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetGuideLocationFailed(message: failureSwitch.mapErrorMessage(failure)));
        }
            , (success){

          emit(GetGuideLocationSuccess(entity: success));
        });
      }
    });
  }
}
