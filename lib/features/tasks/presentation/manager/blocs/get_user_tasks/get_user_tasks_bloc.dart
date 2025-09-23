import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/user_tasks_entity.dart';
import '../../../../domain/use_cases/get_user_tasks_use_case.dart';

part 'get_user_tasks_event.dart';
part 'get_user_tasks_state.dart';

class GetUserTasksBloc extends Bloc<GetUserTasksEvent, GetUserTasksState> {
  final GetUserTasksUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetUserTasksBloc({required this.useCase}) : super(GetUserTasksInitial()) {
    on<GetUserTasksEvent>((event, emit) async{
      if(event is GetUserTasks){
        emit(GetUserTasksLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetUserTasksFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetUserTasksSuccess(entity: success));
        });
      }
    });
  }
}