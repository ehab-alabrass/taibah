import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/health/presentaion/pages/during_hajj/health_guide_during_hajj_content_page.dart';
import 'package:taibah/features/health/presentaion/pages/during_hajj/security_and_safety.dart';

class HealthGuideDuringHajjPage extends StatelessWidget{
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
              child: Text('الدليل الصحي-أثناء الحج',style: TextStyle(fontSize: 20.sp),),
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
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                          HealthGuideDuringHajjContentPage(selectedID: 0)
                          ));

                        }, child: Text('الطعام',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDuringHajjContentPage(selectedID: 1)
                          ));

                        }, child: Text('المياه',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              SecurityAndSafety()
                          ));
                        }, child: Text('الأمن و السلامة',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDuringHajjContentPage(selectedID: 2)
                          ));
                        }, child: Text('النظافة الشخصية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDuringHajjContentPage(selectedID: 3)
                          ));
                        }, child: Text('الإجهاد',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDuringHajjContentPage(selectedID: 4)
                          ));
                        }, child: Text('التدخين',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDuringHajjContentPage(selectedID: 5)
                          ));
                        }, child: Text('الأدوية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDuringHajjContentPage(selectedID: 6)
                          ));
                        }, child: Text('الحلاقة',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),

                  ],)),
            Center(),
          ],),
      ),

    );
  }

}