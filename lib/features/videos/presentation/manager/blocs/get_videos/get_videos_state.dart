part of 'get_videos_bloc.dart';

@immutable
abstract class GetVideosState {}

class GetVideosInitial extends GetVideosState {}

class GetVideosLoading extends GetVideosState {}
class GetVideosSuccess extends GetVideosState {
  final VideosEntity entity;

  GetVideosSuccess({required this.entity});
}
class GetVideosFailed extends GetVideosState {
  final String message;

  GetVideosFailed({required this.message});
}
