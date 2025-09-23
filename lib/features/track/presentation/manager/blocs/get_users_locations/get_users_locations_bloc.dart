import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/users_locations_entity.dart';
import '../../../../domain/use_cases/get_users_locations_use_case.dart';

part 'get_users_locations_event.dart';
part 'get_users_locations_state.dart';

class GetUsersLocationsBloc extends Bloc<GetUsersLocationsEvent, GetUsersLocationsState> {
  final GetUsersLocationsUseCase useCase;
  final FailureSwitch failureSwitch = FailureSwitch();
  GetUsersLocationsBloc({required this.useCase}) : super(GetUsersLocationsInitial()) {
    on<GetUsersLocationsEvent>((event, emit) async{
      if(event is GetUsersLocations){
        emit(GetUsersLocationsLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetUsersLocationsFailed(message: failureSwitch.mapErrorMessage(failure)));
        }
            , (success){
              emit(GetUsersLocationsSuccess(entity: success));
            });
      }
    });
  }
}