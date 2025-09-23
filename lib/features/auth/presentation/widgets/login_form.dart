import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/params/auth_param.dart';
import 'package:taibah/core/utils/shared/fieldes/email_field.dart';
import 'package:taibah/core/utils/shared/fieldes/name_field.dart';
import 'package:taibah/core/utils/shared/fieldes/password_field.dart';
import 'package:taibah/core/utils/shared/fieldes/phone_number_field.dart';

class LoginForm extends StatefulWidget{
  final GlobalKey<FormState> formKey;
  final ValueChanged<AuthParam> onChanged;
  final AuthParam param;

  const LoginForm({super.key, required this.formKey, required this.onChanged, required this.param});
  @override
  State<StatefulWidget> createState() {
    return _LoginForm();
  }

}

class _LoginForm extends State<LoginForm>{
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: Form(
      key: widget.formKey,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
            alignment: Alignment.center,

            child:  EmailField(
              onChanged: (value)=>widget.onChanged(widget.param.copyWith(email: value)),
              validator: widget.param.emptyValidate,
              hintText: 'البريد الإلكتروني',
              currentValue: widget.param.email,

            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
            alignment: Alignment.center,

            child:     PasswordField(
              onChanged: (value)=>widget.onChanged(widget.param.copyWith(password: value)),
              validator: widget.param.emptyValidate,
              hintText: 'كلمة المرور',
              currentValue: widget.param.password,

            ),
          ),



        ],
      ),
    ),);
  }


}