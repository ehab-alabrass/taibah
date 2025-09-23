import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/params/rating_param.dart';
import '../../../../core/utils/shared/fieldes/string_field.dart';

class AddRatingForm extends StatefulWidget{
  final ValueChanged<RatingParam> onChanged;
  final RatingParam param ;
  final GlobalKey formKey;

  const AddRatingForm({super.key, required this.onChanged, required this.param, required this.formKey});
  @override
  State<StatefulWidget> createState() {
    return _AddRatingForm();
  }

}

class _AddRatingForm extends State<AddRatingForm>{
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
                    Text('تعليق : ',style: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold),),
                    StringField(
                        currentValue: widget.param.comment,
                        onChanged: (value)=>widget.onChanged(widget.param.copyWith(comment: value)),
                        validator: widget.param.emptyValidate)
                  ],
                ),
              ),
            ],),
        ));
  }

}