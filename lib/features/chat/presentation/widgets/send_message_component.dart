
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/chat/data/data_sources/remote/chat_remote_data_source.dart';
import 'package:taibah/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:taibah/features/chat/domain/use_cases/send_message_use_case.dart';
import 'package:taibah/features/chat/presentation/manager/blocs/send_message/send_message_bloc.dart';

import '../../../../core/utils/constanst/constants.dart';
import '../../../../core/widgets/app_text_form_field.dart';



class SendMessageComponent extends StatefulWidget {


  @override
  State<SendMessageComponent> createState() => _SendMessageComponentState();
}

class _SendMessageComponentState extends State<SendMessageComponent> {

  TextEditingController messageController = TextEditingController();




  @override
  void initState() {

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_){
      return SendMessageBloc(useCase: SendMessageUseCase(repository: ChatRepositoryImpl(remoteDataSource:
      ChatRemoteDataSourceWithDio(dio: Dio()))));
    },child: BlocConsumer<SendMessageBloc,SendMessageState>(
      listener: (context,state){
        if(state is SendMessageSuccess){
          context.read<SendMessageBloc>().param.clear();
          setState(() {


          });
        }
      },
      builder: (context,state){
        return Column(
          children: [
            SizedBox.shrink(),
            Container(
              padding: EdgeInsets.only(top: 16, right: 16, left: 16, bottom: 28),
              decoration: BoxDecoration(color: Colors.white, boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ]),
              child: Row(
                children: [
                  Expanded(
                    child:

                    TextFormField(
                      controller: messageController,
                      readOnly: false,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        isDense: true,
                        contentPadding:  const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                        focusedBorder:
                            OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color.fromARGB(255, 221, 221, 221),
                                width: 1.3,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                        enabledBorder:
                            OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color.fromARGB(255, 221, 221, 221),
                                width: 1.3,
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                        errorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 1.3,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 1.3,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),

                        fillColor:  Colors.white,
                        filled: true,
                        alignLabelWithHint: true,
                      ),
                      obscureText: false,
                      cursorColor: Colors.blue,
                      textAlignVertical: TextAlignVertical.top,

                      validator: context.read<SendMessageBloc>().param.emptyValidate,
                      onChanged: (value){
                        setState(() {
                          context.read<SendMessageBloc>().param = context.read<SendMessageBloc>().param.copyWith(messageContent: value);
                        log('message content : ${ context.read<SendMessageBloc>().param.messageContent}');
                        });
                      },
                    ),
                  ),
                  const SizedBox(
                    width: 16,
                  ),

                  const SizedBox(
                    width: 16,
                  ),
                  InkWell(
                    onTap: () {
                      log('message content befor send ${context.read<SendMessageBloc>().param.messageContent}');

                      if (context.read<SendMessageBloc>().param.messageContent!=null &&
                          context.read<SendMessageBloc>().param.messageContent!='') {
                        context.read<SendMessageBloc>().add(SendMessage());
                        log('message content when send ${context.read<SendMessageBloc>().param.messageContent}');
                        messageController.clear();

                      }


                      setState(() {});
                    },
                    child: Container(
                      height: 46,
                      width: 46,
                      padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color:AppColors.fourthColor,
                      ),
                      child: const Icon(
                        Icons.send_sharp,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    ),);
  }
}
