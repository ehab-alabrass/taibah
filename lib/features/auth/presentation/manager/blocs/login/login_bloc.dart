import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/params/auth_param.dart';
import 'package:taibah/core/utils/helpers/failure_switch.dart';
import 'package:taibah/features/auth/domain/entities/auth_entity.dart';

import '../../../../../../main.dart';
import '../../../../domain/use_cases/login_use_case.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase useCase;
   AuthParam param = AuthParam.newParam();
  FailureSwitch failureSwitch = FailureSwitch();
  LoginBloc({required this.useCase}) : super(LoginInitial()) {
    on<LoginEvent>((event, emit) async {
      if (event is DoLogin) {
        emit(LoginLoading());

        final response = await useCase.call(event.param);

        response.fold((failure) {
          emit(LoginFailed(message: failureSwitch.mapErrorMessage(failure)));
        },
                (success) {

          emit(LoginSuccess(entity: success));
        });
      }
    });
  }
}
