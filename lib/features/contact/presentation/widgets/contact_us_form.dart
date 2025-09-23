import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/shared/fieldes/string_field.dart';
import 'package:taibah/core/utils/shared/widgets/string_selector.dart';

import '../../../../core/params/contact_param.dart';

class ContactUsForm extends StatefulWidget{
  final ValueChanged<ContactParam> onChanged;
  final GlobalKey formKey ;
  final ContactParam param;

  const ContactUsForm({super.key, required this.onChanged, required this.formKey, required this.param});
  @override
  State<StatefulWidget> createState() {
   return _ContactUsForm();
  }

}

class _ContactUsForm extends State<ContactUsForm>{
  List<String> options = [
    'حجز موعد مع مكتب',
  'دعم فني',
    'مقترحات',
    'أسباب أخرى'
  ];
  @override
  Widget build(BuildContext context) {
    double itemHeight = 120.h;
    return Form(
        key: widget.formKey,
        child:
      SingleChildScrollView (
          child:Container(
         height: 620.h,
         alignment: Alignment.center,
         child:  Column(
           mainAxisAlignment: MainAxisAlignment.spaceAround,
           children: [
           Container(
             height: itemHeight,
             width: 300.w,
             alignment: Alignment.center,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
               Text('الاسم'),
               Container(
                 height: itemHeight/2,
                 width: 300.w,
                 alignment: Alignment.center,
                 child: StringField(
                     onChanged:(value)=> widget.onChanged(widget.param.copyWith(name:value )),
                     validator: widget.param.emptyValidate),
               )

             ],),
           ),
           Container(
             height: itemHeight,
             width: 300.w,
             alignment: Alignment.center,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
               Text('البريد الإلكتروني'),
               Container(height: itemHeight/2,
                 width: 300.w,
                 alignment: Alignment.center,
                 child: StringField(
                     onChanged:(value)=> widget.onChanged(widget.param.copyWith(email:value )),
                     validator: widget.param.validateEmail),
               )

             ],),
           ),
           Container(
             height: itemHeight,
             width: 300.w,
             alignment: Alignment.center,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
               Text('عنوان الرسالة'),
               Container(height: itemHeight/2,
                 width: 300.w,
                 alignment: Alignment.center,
                 child: StringField(
                     onChanged:(value)=> widget.onChanged(widget.param.copyWith(title:value )),
                     validator: widget.param.emptyValidate),
               )

             ],),
           ),
           Container(
             height: itemHeight,
             width: 300.w,
             alignment: Alignment.center,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
               Text('مضمون الرسالة'),
               Container(
                 height: itemHeight/2,
                 width: 300.w,
                 alignment: Alignment.center,
                 child: StringField(
                     onChanged:(value)=> widget.onChanged(widget.param.copyWith(message:value )),
                     validator: widget.param.emptyValidate),
               )

             ],),
           ),
           Container(
             height: itemHeight,
             width: 300.w,
             alignment: Alignment.center,
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
               Text('سبب الرسالة'),
               Container(
                 height: itemHeight/2,
                 width: 300.w,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(15),
                   border: Border.all(color: Colors.black.withOpacity(0.5),
                     
                   )
                 ),
                 alignment: Alignment.center,
                 child:StringSelector(
                   onChanged:(value)=> widget.onChanged(widget.param.copyWith(reason:value )),
                   options: options,
                   initialValue: options.first,
                 ),
               )

             ],),
           ),
         ],),
       )));
  }

}