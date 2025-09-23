import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/constanst/app_colors.dart';

class HotelsContentWidget extends StatelessWidget{
  final String mainText;
  final String text;

  const HotelsContentWidget({super.key, required this.mainText, required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(25.dm),
      child:SingleChildScrollView(child:  Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: EdgeInsets.all(5.dg),
            alignment: Alignment.center,
            width: 400.w,
            height: 80.h,
            decoration: BoxDecoration(
                border: Border.all(),
                borderRadius: BorderRadius.circular(15.dg),
                color:AppColors.fourthColor
            ),
            child:Text(
              textAlign: TextAlign.center,
              mainText,style: TextStyle(fontSize: 20.sp,color: AppColors.primary),),
          ),
          SizedBox(height: 15.h,),
          Container(
            height: 600.h,
            child:SingleChildScrollView(
              child: Text(
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                text,style: TextStyle(fontSize: 16.sp),),),
          )
        ],
      ),),
    );
  }

}