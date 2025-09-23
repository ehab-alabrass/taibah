import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/questions_entity.dart';
import '../../../../domain/use_cases/get_questions_use_case.dart';

part 'get_questions_event.dart';
part 'get_questions_state.dart';

class GetQuestionsBloc extends Bloc<GetQuestionsEvent, GetQuestionsState> {
  final GetQuestionsUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetQuestionsBloc({required this.useCase}) : super(GetQuestionsInitial()) {
    on<GetQuestionsEvent>((event, emit) async{
      if(event is GetQuestions){
        emit(GetQuestionsLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetQuestionsFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetQuestionsSuccess(entity: success));
        });
      }
    });
  }
}