import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/shared/fieldes/email_field.dart';
import 'package:taibah/core/utils/shared/fieldes/number_field.dart';
import 'package:taibah/core/utils/shared/fieldes/string_field.dart';

import '../../../../core/params/request_param.dart';
import '../../../../core/utils/shared/fieldes/BirthDateFormField.dart';

class AddRequestForm extends StatefulWidget{
  final ValueChanged<RequestParam> onChanged;
  final RequestParam param;
  final GlobalKey formKey;

  const AddRequestForm({super.key, required this.onChanged, required this.param, required this.formKey});
  @override
  State<StatefulWidget> createState() {
    return _AddRequestForm();
  }

}

class _AddRequestForm extends State<AddRequestForm>{

  @override
  Widget build(BuildContext context) {
  double itemHeight = 100.h;
    return Form(
        key: widget.formKey,
        child: SingleChildScrollView(
          child: Container(
          height: 500.h,
          alignment: Alignment.center,
          child: SingleChildScrollView(child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                width: 300.w,
                height: itemHeight,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('الحالة الصحية'),
                    StringField(
                        currentValue: widget.param.healthState,
                        onChanged: (value)=>widget.onChanged(widget.param.copyWith(healthState: value)),
                        validator: widget.param.emptyValidate)
                  ],
                ),
              ),
              Container(
                width: 300.w,
                height: itemHeight+50,
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('تاريخ الميلاد'),
                    BirthDateFormField(
                      onChanged: (value)=>widget.onChanged(widget.param.copyWith(birthDate: value)),
                      label: '',
                      currentValue: widget.param.birthDate,
                      validator: widget.param.emptyValidateDateTime,
                    )
                  ],
                ),
              ),

            ],
          ),)
        ),));
  }

}