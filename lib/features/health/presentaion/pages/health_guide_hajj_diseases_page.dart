import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';

import 'health_guide_hajj_diseases_content_page.dart';

class HealthGuideHajjDiseasesPage extends StatelessWidget{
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
              child: Text('الدليل الصحي-أمراض الحج',style: TextStyle(fontSize: 20.sp),),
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
                              HealthGuideDiseasesHajjContentPage(selectedID: 0,)
                          ));
                        }, child: Text('الجهاز التنفسي',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDiseasesHajjContentPage(selectedID: 1,)
                          ));
                        }, child: Text('النزلات المعوية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDiseasesHajjContentPage(selectedID: 2,)
                          ));
                        }, child: Text('الأمراض الجلدية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDiseasesHajjContentPage(selectedID: 3,)
                          ));
                        }, child: Text('الإصابات الحرارية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDiseasesHajjContentPage(selectedID: 4,)
                          ));
                        }, child: Text('الحمى الشوكية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDiseasesHajjContentPage(selectedID: 5,)
                          ));
                        }, child: Text('الإجهاد العضلي',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>
                              HealthGuideDiseasesHajjContentPage(selectedID: 6,)
                          ));
                        }, child: Text('أمراض مابعد الحج',style: TextStyle(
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