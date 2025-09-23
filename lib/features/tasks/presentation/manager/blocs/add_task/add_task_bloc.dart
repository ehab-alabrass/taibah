import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/task_param.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/add_task_use_case.dart';

part 'add_task_event.dart';
part 'add_task_state.dart';

class AddTaskBloc extends Bloc<AddTaskEvent, AddTaskState> {
  final AddTaskUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  TaskParam param = TaskParam.newParam();
  AddTaskBloc({required this.useCase}) : super(AddTaskInitial()) {
    on<AddTaskEvent>((event, emit) async{
      if(event is AddTask){
        emit(AddTaskLoading());
        final response = await useCase.call(param);
        response.fold((failure){
          emit(AddTaskFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(AddTaskSuccess(message: 'success'));
        });
      }
    });
  }
}
