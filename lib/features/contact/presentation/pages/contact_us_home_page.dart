import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/features/contact/data/data_sources/remote/contact_remote_data_source.dart';
import 'package:taibah/features/contact/data/repositories/contact_repository_impl.dart';
import 'package:taibah/features/contact/domain/use_cases/send_contact_use_case.dart';
import 'package:taibah/features/contact/presentation/manager/blocs/send_contact/send_contact_bloc.dart';
import 'package:taibah/features/contact/presentation/widgets/contact_us_form.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class ContactUsHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
   return _ContactUsHomePage();
  }

}

class _ContactUsHomePage extends State<ContactUsHomePage>{
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text('تواصل معنا',style: TextStyle(color: Colors.white),),
       centerTitle: true,
     ),
     body: Column(children: [
       Expanded(child: Container(
         alignment: Alignment.center,
         child:BlocProvider(create: (_){
           return SendContactBloc(useCase: SendContactUseCase(repository: ContactRepositoryImpl(remoteDataSource:
           ContactRemoteDataSourceWithDio(dio: Dio()))));
         },
         child: BlocConsumer<SendContactBloc,SendContactState>(
           listener: (context,state){},
           builder: (context,state){
             return

              SingleChildScrollView(
                child:  Column(children: [
                  ContactUsForm(onChanged: (value){
                    setState(() {
                      context.read<SendContactBloc>().param = value;
                    });
                  }, formKey: formKey, param: context.read<SendContactBloc>().param),
                  TextButton(
                      style:TextButton.styleFrom(backgroundColor: AppColors.fourthColor,
                      fixedSize: Size(200, 50)),
                      onPressed: (){
                    bool isValid = formKey.currentState!.validate();
                    if(isValid) {
                      context.read<SendContactBloc>().add(SendContact());
                    }
                  }, child: (state is SendContactLoading)?CircularProgressIndicator():
                  Text('إرسال',style: TextStyle(color: Colors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold),))
                ],),
              );
           },
         ),),
       )),

       Container(
       height: 50.h,
       decoration: BoxDecoration(
         color: AppColors.fourthColor,
         borderRadius: BorderRadius.only(
           topLeft: Radius.circular(5),
           topRight: Radius.circular(5),
         )
       ),
       )
     ],),
   );
  }

}