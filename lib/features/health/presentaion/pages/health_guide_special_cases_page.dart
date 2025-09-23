import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/health/presentaion/pages/health_guide_special_cases_content_page.dart';

class HealthGuideSpecialCasesPage extends StatelessWidget{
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
              child: Text('الدليل الصحي-حالات خاصة',style: TextStyle(fontSize: 20.sp),),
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
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesContentPage(selectedID: 0)));

                        }, child: Text('السكري',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesContentPage(selectedID: 1)));
                        }, child: Text('الربو',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesContentPage(selectedID: 2)));
                        }, child: Text('القلب',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesContentPage(selectedID: 3)));

                        }, child: Text('الحساسية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesContentPage(selectedID: 4)));
                        }, child: Text('الكلى',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesContentPage(selectedID: 5)));
                        }, child: Text('الصرع',style: TextStyle(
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