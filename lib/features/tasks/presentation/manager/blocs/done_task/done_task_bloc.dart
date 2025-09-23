import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/done_task_use_case.dart';

part 'done_task_event.dart';
part 'done_task_state.dart';

class DoneTaskBloc extends Bloc<DoneTaskEvent, DoneTaskState> {
  final DoneTaskUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  DoneTaskBloc({required this.useCase}) : super(DoneTaskInitial()) {
    on<DoneTaskEvent>((event, emit) async{
      if(event is DoneTask){
        emit(DoneTaskLoading());
        final response = await useCase.call(event.taskID);
        response.fold((failure){
          emit(DoneTaskFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(DoneTaskSuccess(message: 'success'));
        });
      }
    });
  }
}
