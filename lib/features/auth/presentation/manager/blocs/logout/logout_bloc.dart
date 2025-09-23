import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../../../main.dart';
import '../../../../domain/use_cases/logout_use_case.dart';

part 'logout_event.dart';
part 'logout_state.dart';

class LogoutBloc extends Bloc<LogoutEvent, LogoutState> {
  final LogoutUseCase useCase;

  FailureSwitch failureSwitch = FailureSwitch();
  LogoutBloc({required this.useCase}) : super(LogoutInitial()) {
    on<LogoutEvent>((event, emit) async {
      if (event is DoLogout) {
        emit(LogoutLoading());

        final response = await useCase.call();
        response.fold((failure) {
          emit(LogoutFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success) {
          // token = '';
          emit(LogoutSuccess());
        });
      }
    });
  }
}
