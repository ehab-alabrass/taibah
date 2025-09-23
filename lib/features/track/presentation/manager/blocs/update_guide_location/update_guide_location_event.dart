part of 'update_guide_location_bloc.dart';

@immutable
abstract class UpdateGuideLocationEvent {}
class UpdateGuideLocation extends UpdateGuideLocationEvent{
  final LocationParam param;

  UpdateGuideLocation({required this.param});
}
