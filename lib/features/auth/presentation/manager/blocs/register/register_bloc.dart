import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/params/auth_param.dart';
import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../../../main.dart';
import '../../../../domain/entities/auth_entity.dart';
import '../../../../domain/use_cases/register_use_case.dart';

part 'register_event.dart';
part 'register_state.dart';

class RegisterBloc extends Bloc<RegisterEvent, RegisterState> {
  final RegisterUseCase useCase;
   AuthParam param = AuthParam.newParam();
  FailureSwitch failureSwitch = FailureSwitch();
  RegisterBloc({required this.useCase}) : super(RegisterInitial()) {
    on<RegisterEvent>((event, emit) async {
      if (event is DoRegister) {
        emit(RegisterLoading());

        final response = await useCase.call(event.param);
        response.fold((failure) {
          emit(RegisterFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success) {

          emit(RegisterSuccess(entity: success));
        });
      }
    });
  }
}
