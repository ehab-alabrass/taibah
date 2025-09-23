import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/features/prayers/domain/entities/prayers_entity.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/get_prayers_use_case.dart';

part 'get_prayers_event.dart';
part 'get_prayers_state.dart';

class GetPrayersBloc extends Bloc<GetPrayersEvent, GetPrayersState> {
  final GetPrayersUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetPrayersBloc({required this.useCase}) : super(GetPrayersInitial()) {
    on<GetPrayersEvent>((event, emit) async{
      if(event is GetPrayers){
        emit(GetPrayersLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetPrayersFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetPrayersSuccess(entity: success));
        });
      }
    });
  }
}