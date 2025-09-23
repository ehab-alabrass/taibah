
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/entities/offices_entity.dart';
import '../../../../domain/use_cases/get_offices_use_case.dart';

part 'get_offices_event.dart';
part 'get_offices_state.dart';

class GetOfficesBloc extends Bloc<GetOfficesEvent, GetOfficesState> {
  final GetOfficesUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetOfficesBloc({required this.useCase}) : super(GetOfficesInitial()) {
    on<GetOfficesEvent>((event, emit) async{
      if(event is GetOffices){
        emit(GetOfficesLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetOfficesFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success){
          emit(GetOfficesSuccess(entity: success));
        });
      }
    });
  }
}
