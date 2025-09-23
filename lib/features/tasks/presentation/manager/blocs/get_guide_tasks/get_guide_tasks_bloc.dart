import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/guide_tasks_entity.dart';
import '../../../../domain/use_cases/get_guide_tasks_use_case.dart';

part 'get_guide_tasks_event.dart';
part 'get_guide_tasks_state.dart';

class GetGuideTasksBloc extends Bloc<GetGuideTasksEvent, GetGuideTasksState> {
  final GetGuideTasksUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetGuideTasksBloc({required this.useCase}) : super(GetGuideTasksInitial()) {
    on<GetGuideTasksEvent>((event, emit) async{
      if(event is GetGuideTasks){
        emit(GetGuideTasksLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetGuideTasksFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetGuideTasksSuccess(entity: success));
        });
      }
    });
  }
}