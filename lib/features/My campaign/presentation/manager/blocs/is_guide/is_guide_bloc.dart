
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/features/My%20campaign/domain/entities/is_guide_entity.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/is_guide_use_case.dart';

part 'is_guide_event.dart';
part 'is_guide_state.dart';

class IsGuideBloc extends Bloc<IsGuideEvent, IsGuideState> {
  final IsGuideUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  IsGuideBloc({required this.useCase}) : super(IsGuideInitial()) {
    on<IsGuideEvent>((event, emit) async{
      if(event is IsGuide){
        emit(IsGuideLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(IsGuideFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(IsGuideSuccess(entity: success));
        });
      }
    });
  }
}