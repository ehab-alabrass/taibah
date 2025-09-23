part of 'send_request_bloc.dart';

@immutable
abstract class SendRequestEvent {}
class SendRequest extends SendRequestEvent{
  final int id;
  final int transportId;
  final int hotelMakkahID;
  final int hotelMadinahID;
  SendRequest({required this.id,required this.transportId,required this.hotelMakkahID,required this.hotelMadinahID});
}
