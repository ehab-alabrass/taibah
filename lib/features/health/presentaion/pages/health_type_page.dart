import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/health/presentaion/pages/health_guide_page.dart';
import 'package:taibah/features/health/presentaion/pages/hospitals_page.dart';

class HealthTypePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الصحة'),
        centerTitle: true,

      ),
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(25.dm),
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.symmetric(vertical: 25),
            child:
            TextButton(
                style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                Size(300.w,50.h)
                ),
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuidePage()));
                }, child: Text('الدليل الصحي',style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp
            ),))),
            TextButton(
                style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                Size(300.w,50.h)
                ),
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>HospitalsPage()));

                }, child: Text('المستشفيات',style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp
            ),)),

          ],
        ),
      ),
    );
  }

}