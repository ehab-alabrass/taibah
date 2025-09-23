import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/params/task_param.dart';
import '../../../../core/utils/shared/fieldes/BirthDateFormField.dart';
import '../../../../core/utils/shared/fieldes/string_field.dart';

class AddTaskForm extends StatefulWidget{
  final ValueChanged<TaskParam> onChanged;
  final TaskParam param ;
  final GlobalKey formKey;

  const AddTaskForm({super.key, required this.onChanged, required this.param, required this.formKey});
  @override
  State<StatefulWidget> createState() {
    return _AddTaskForm();
  }

}

class _AddTaskForm extends State<AddTaskForm>{
  @override
  Widget build(BuildContext context) {
    double itemHeight = 100.h;
    return Form(
        key: widget.formKey,
        child: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Container(
            width: 300.w,
            height: itemHeight+50,
            alignment: Alignment.center,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('المهمة : ',style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold),),
                StringField(
                    currentValue: widget.param.taskContent,
                    onChanged: (value)=>widget.onChanged(widget.param.copyWith(taskContent: value)),
                    validator: widget.param.emptyValidate)
              ],
            ),
          ),
        ],),
    ));
  }

}