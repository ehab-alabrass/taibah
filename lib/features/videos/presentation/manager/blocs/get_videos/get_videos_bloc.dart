import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:taibah/core/utils/helpers/failure_switch.dart';
import 'package:taibah/features/videos/domain/entities/videos_entity.dart';

import '../../../../domain/use_cases/get_videos_use_case.dart';
import 'package:video_player/video_player.dart';
part 'get_videos_event.dart';
part 'get_videos_state.dart';

class GetVideosBloc extends Bloc<GetVideosEvent, GetVideosState> {
  final GetVideosUseCase useCase;
  FailureSwitch failureSwitch = FailureSwitch();
  List<VideoPlayerController> videos = [];
  GetVideosBloc({required this.useCase}) : super(GetVideosInitial()) {
    on<GetVideosEvent>((event, emit)async {
      if(event is GetVideos){
        emit(GetVideosLoading());
        final response = await useCase.call();
        response.fold((failure){
          emit(GetVideosFailed(message: failureSwitch.mapErrorMessage(failure)));
        },
                (success){
                  // for(int i=0;i<success.videos!.length;i++){
                  //   log('${success.videos![i].url}');
                  //   VideoPlayerController controller = VideoPlayerController.networkUrl(Uri.parse('http://10.0.2.2:8000${success.videos![i].url}'));
                  //   controller.initialize().then((_){
                  //   });
                  //   controller.setLooping(true);
                  //   videos.add(controller);
                  // }
          emit (GetVideosSuccess(entity: success));

        });
      }
    });
  }
}
