part of 'rate_guide_bloc.dart';

@immutable
abstract class RateGuideEvent {}
class RateGuide extends RateGuideEvent{
  final RatingParam param;
  final int id;

  RateGuide({required this.param, required this.id});
}
