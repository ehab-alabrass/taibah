import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

class ContentWidget extends StatelessWidget{
  final String title;
  final String content;

  const ContentWidget({super.key, required this.title, required this.content});
  @override
  Widget build(BuildContext context) {
   return Column(
     crossAxisAlignment: CrossAxisAlignment.center,
     children: [
       Padding(padding: EdgeInsets.symmetric(vertical: 10.dm),
       child:
       Container(
         width: 100.w,
         height: 50.h,
         alignment: Alignment.center,
         decoration: BoxDecoration(
           borderRadius: BorderRadius.circular(25),
           color: AppColors.fourthColor,
         ),
         child: Text(title,style: TextStyle(color: AppColors.primary,
         fontSize: 20.sp,
         fontWeight: FontWeight.bold),),
       )),
       SingleChildScrollView(
       child:Container(
         width: 370.w,
         height: 450.h,
         decoration: BoxDecoration(
           border: Border.all(color: AppColors.primary.withOpacity(0.5))
         ),
         alignment: Alignment.center,
         child: SingleChildScrollView(
           child: Text(content,
             textAlign: TextAlign.center,
             style: TextStyle(fontSize: 20.sp),),
         ),
       )
       ),
     ],
   );
  }

}