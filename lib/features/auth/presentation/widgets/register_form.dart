import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/params/auth_param.dart';
import 'package:taibah/core/utils/shared/fieldes/email_field.dart';
import 'package:taibah/core/utils/shared/fieldes/name_field.dart';
import 'package:taibah/core/utils/shared/fieldes/password_field.dart';
import 'package:taibah/core/utils/shared/fieldes/phone_number_field.dart';

class RegisterForm extends StatefulWidget{
  final GlobalKey<FormState> formKey;
  final ValueChanged<AuthParam> onChanged;
  final AuthParam param;

  const RegisterForm({super.key, required this.formKey, required this.onChanged, required this.param});
  @override
  State<StatefulWidget> createState() {
   return _RegisterForm();
  }

}

class _RegisterForm extends State<RegisterForm>{
  @override
  Widget build(BuildContext context) {
   return SingleChildScrollView(child: Form(
     key: widget.formKey,
     child: Column(
       children: [
Container(
  padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
  alignment: Alignment.center,
  // decoration: BoxDecoration(
  //   borderRadius: BorderRadius.circular(100),
  //   border: Border.all(color: CupertinoColors.black)
  //
  // ),
  child:   NameField(
    onChanged: (value)=>widget.onChanged(widget.param.copyWith(firstName: value)),
    validator: widget.param.emptyValidate,
    hintText: 'الاسم الأول',
    currentValue: widget.param.firstName,

  ),
),
         Container(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           alignment: Alignment.center,
           // decoration: BoxDecoration(
           //   borderRadius: BorderRadius.circular(100),
           //   border: Border.all(color: CupertinoColors.black)
           //
           // ),
           child:   NameField(
             onChanged: (value)=>widget.onChanged(widget.param.copyWith(lastName: value)),
             validator: widget.param.emptyValidate,
             hintText: 'الكنية',
             currentValue: widget.param.lastName,

           ),
         ),


         Container(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           alignment: Alignment.center,
           // decoration: BoxDecoration(
           //   borderRadius: BorderRadius.circular(100),
           //   border: Border.all(color: CupertinoColors.black)
           //
           // ),
           child:    PhoneNumberField(
             onChanged: (value)=>widget.onChanged(widget.param.copyWith(phone: value)),
             validator: widget.param.emptyValidate,
             hintText: 'رقم الموبايل',
             currentValue: widget.param.phone,

           ),
         ),

         Container(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           alignment: Alignment.center,
           // decoration: BoxDecoration(
           //   borderRadius: BorderRadius.circular(100),
           //   border: Border.all(color: CupertinoColors.black)
           //
           // ),
           child:   EmailField(
             onChanged: (value)=>widget.onChanged(widget.param.copyWith(email: value)),
             validator: widget.param.validateEmail,
             hintText: 'البريد الإلكتروني',
             currentValue: widget.param.email,

           ),
         ),


         Container(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           alignment: Alignment.center,
           // decoration: BoxDecoration(
           //   borderRadius: BorderRadius.circular(100),
           //   border: Border.all(color: CupertinoColors.black)
           //
           // ),
           child:      PasswordField(
             onChanged: (value)=>widget.onChanged(widget.param.copyWith(password: value)),
             validator: widget.param.validatePassword,
             hintText: 'كلمة المرور',
             currentValue: widget.param.password,

           ),
         ),


         Container(
           padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
           alignment: Alignment.center,
           // decoration: BoxDecoration(
           //   borderRadius: BorderRadius.circular(100),
           //   border: Border.all(color: CupertinoColors.black)
           //
           // ),
           child: PasswordField(
             onChanged: (value)=>widget.onChanged(widget.param.copyWith(cPassword: value)),
             validator: (value)=>widget.param.validateConfirmPassword(value, widget.param.password),
             hintText: 'تأكيد كلمة المرور',
             currentValue: widget.param.cPassword,

           ),
         ),


       ],
     ),
   ),);
  }


}