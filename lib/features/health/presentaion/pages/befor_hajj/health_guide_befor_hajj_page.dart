import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/health/presentaion/pages/befor_hajj/vaccinations.dart';

import 'health_guide_befor_hajj_content_page.dart';

class HealthGuideBeforHajjPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.fourthColor,
        title: Text('الصحة'),
        centerTitle: true,


      ),
      body: Container(
        padding: EdgeInsets.all(25.dm),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: 450.w,
              height: 60.h,
              decoration: BoxDecoration(
                border: const Border(
                    top: BorderSide(),
                    bottom: BorderSide(),
                    left: BorderSide(),
                    right: BorderSide()
                ),
                borderRadius: BorderRadius.circular(15),
                color:AppColors.fourthColor,
              ),
              alignment: Alignment.center,
              child: Text('الدليل الصحي-قبل الحج',style: TextStyle(fontSize: 20.sp),),
            ),
            Container(
                alignment: Alignment.center,
                height: 450.h,
                child:
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){

                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Vaccinations()));
                        }, child: Text('التطعيمات',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const HealthGuideBeforHajjContentPage(selectedID: 0,

                          )));
                        }, child: Text('الحقيبة الطبية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const HealthGuideBeforHajjContentPage(selectedID: 1,

                          )));

                        }, child: Text('البطاقة الطبية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const HealthGuideBeforHajjContentPage(selectedID: 2,

                          )));

                        }, child: Text('مواد النظافة',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const HealthGuideBeforHajjContentPage(selectedID:3,

                          )));

                        }, child: Text('المظلة الشمسية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>const HealthGuideBeforHajjContentPage(selectedID: 4,

                          )));

                        }, child: Text('ملابس مناسبة',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),

                  ],))
          ],),
      ),

    );
  }

}