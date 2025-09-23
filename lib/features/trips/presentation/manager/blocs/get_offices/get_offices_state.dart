part of 'get_offices_bloc.dart';

@immutable
abstract class GetOfficesState {}

class GetOfficesInitial extends GetOfficesState {}

class GetOfficesSuccess extends GetOfficesState {
  final OfficesEntity entity;

  GetOfficesSuccess({required this.entity});
}
class GetOfficesLoading extends GetOfficesState{}
class GetOfficesFailed extends GetOfficesState{
  final String message ;

  GetOfficesFailed({required this.message});
}