import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/refresh_use_case.dart';

part 'refresh_event.dart';
part 'refresh_state.dart';

class RefreshBloc extends Bloc<RefreshEvent, RefreshState> {
  final RefreshUseCase useCase;

  FailureSwitch failureSwitch = FailureSwitch();
  RefreshBloc({required this.useCase}) : super(RefreshInitial()) {
    on<RefreshEvent>((event, emit) async {
      if (event is DoRefresh) {
        emit(RefreshLoading());

        final response = await useCase.call();
        response.fold((failure) {
          emit(RefreshFailed(message: failureSwitch.mapErrorMessage(failure)));
        }, (success) {
          emit(RefreshSuccess());
        });
      }
    });
  }
}
