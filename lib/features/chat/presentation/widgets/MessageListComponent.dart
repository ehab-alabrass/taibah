import 'package:flutter/widgets.dart';
import 'package:taibah/features/chat/presentation/widgets/receiver_msg_item_component.dart';
import 'package:taibah/features/chat/presentation/widgets/send_message_component.dart';
import 'package:taibah/features/chat/presentation/widgets/sender_msg_item_component.dart';

import '../../domain/entities/chat_room_entity.dart';


class MessagesListComponent extends StatelessWidget {
  const MessagesListComponent({
    super.key,
    required this.scrollController,
    required this.chatDetailsEntity,
    required this.currentUser,
  });

  final ScrollController scrollController;
  final ChatRoomEntity? chatDetailsEntity;
  final int currentUser;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Expanded(
        child: ListView.builder(
            controller: scrollController,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 30),
            itemCount: chatDetailsEntity!.chatRoomDetails!.messages!.length,
            itemBuilder: (context, i) {
              MessageEntity message = chatDetailsEntity!.chatRoomDetails!.messages![i] ;
              if (currentUser != message.userId) {
                return ReceiverMsgItemComponent(
                  message: message,
                );
              } else {
                return SenderMsgItemComponent(
                  message: message,
                );
              }
            }),
      ),
      SendMessageComponent(
      ),
    ]);
  }
}
