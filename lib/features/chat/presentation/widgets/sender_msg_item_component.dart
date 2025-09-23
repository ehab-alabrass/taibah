import 'package:flutter/material.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/chat/domain/entities/chat_room_entity.dart';

import 'package:url_launcher/url_launcher.dart';

import '../../../../core/utils/constanst/constants.dart';


class SenderMsgItemComponent extends StatelessWidget {
  const SenderMsgItemComponent({
    super.key,
    required this.message,
  });

  final MessageEntity message;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                width: Sizes.getWidth(context),
                decoration: const BoxDecoration(
                  color: AppColors.fourthColor,
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                    topLeft: Radius.circular(8),
                  ),
                ),
                child:
                // message.type == "IMAGE"
                //     ? CachedImageWidget(
                //         imgUrl: message.content.toString(),
                //         height: Sizes.getHeight(context) * 0.2,
                //         width: 30,
                //         fit: BoxFit.fill,
                //       )
                //     : message.type == "FILE"
                //         ? InkWell(
                //             onTap: () {
                //               launchUrl(Uri.parse(message.content.toString()));
                //             },
                //             child: const Row(
                //               mainAxisAlignment: MainAxisAlignment.center,
                //               children: [
                //                 Icon(
                //                   Icons.file_copy_outlined,
                //                   size: 30,
                //                   color: Colors.white,
                //                 ),
                //                 SizedBox(width: 10),
                //                 Text("Open File",
                //                     style: TextStyle(
                //                         fontSize: 16, color: Colors.white)),
                //               ],
                //             ))
                //         : message.type == "AUDIO"
                //             ? AudioMessage(source: message.content.toString())
                //             :
                Text(
                  message.content.toString(),
                  style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w400),
                ),
              ),
              const SizedBox(
                height: 6,
              ),
              Text(
                '${message.getMessageHistory()}',
                style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text('${message.sender}'),
      ],
    );
  }
}
