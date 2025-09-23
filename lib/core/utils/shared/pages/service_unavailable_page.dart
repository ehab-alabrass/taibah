import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

class ServiceUnavailablePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:  Center(child: Text(
        textAlign: TextAlign.center,
        'هذه الخدمة لا تعمل حتى تقوم بحجز رحلة ويقبل الطلب ',style:
        TextStyle(color: AppColors.primary,fontSize: 25.sp,
        fontWeight: FontWeight.bold,
        ),),),
    );
  }

}