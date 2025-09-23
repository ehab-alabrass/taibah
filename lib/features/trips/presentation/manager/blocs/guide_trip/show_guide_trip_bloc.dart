import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'show_guide_trip_event.dart';
part 'show_guide_trip_state.dart';

class ShowGuideTripBloc extends Bloc<ShowGuideTripEvent, ShowGuideTripState> {
  ShowGuideTripBloc() : super(ShowGuideTripInitial()) {
    on<ShowGuideTripEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}
