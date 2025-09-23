import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';

import '../../../../../../core/utils/helpers/failure_switch.dart';
import '../../../../domain/use_cases/get_chat_room_use_case.dart';

part 'get_chat_room_event.dart';
part 'get_chat_room_state.dart';

class GetChatRoomBloc extends Bloc<GetChatRoomEvent, GetChatRoomState> {
  final GetChatRoomUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  GetChatRoomBloc({required this.useCase}) : super(GetChatRoomInitial()) {
    on<GetChatRoomEvent>((event, emit) async {
      if (event is GetChatRoom) {
        emit(GetChatRoomLoading());

        final response = await useCase.call();

        response.fold((failure) {
          emit(GetChatRoomFailed(message: failureSwitch.mapErrorMessage(failure)));
        },
                (success) {

              emit(GetChatRoomSuccess(entity: success));
            });
      }
    });
  }
}
