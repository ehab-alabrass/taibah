import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/health/presentaion/pages/befor_hajj/health_guide_befor_hajj_page.dart';
import 'package:taibah/features/health/presentaion/pages/during_hajj/health_guide_during_hajj_page.dart';
import 'package:taibah/features/health/presentaion/pages/health_guide_hajj_diseases_page.dart';
import 'package:taibah/features/health/presentaion/pages/health_guide_special_cases_page.dart';
import 'package:taibah/features/health/presentaion/pages/health_guide_swine_flu_content_page.dart';
import 'package:taibah/features/health/presentaion/pages/health_guide_women_and_hajj_page.dart';

class HealthGuidePage extends StatelessWidget{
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
           child: Text('الدليل الصحي',style: TextStyle(fontSize: 20.sp),),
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
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideBeforHajjPage()));
               }, child: Text('قبل الحج',style: TextStyle(
               color: Colors.white,
               fontSize: 16.sp
           ),)),
             TextButton(
                 style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                 Size(300.w,50.h)
                 ),
                 onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideDuringHajjPage()));
                 }, child: Text('أثناء الحج',style: TextStyle(
                 color: Colors.white,
                 fontSize: 16.sp
             ),)),
             TextButton(
                 style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                 Size(300.w,50.h)
                 ),
                 onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideHajjDiseasesPage()));

                 }, child: Text('أمراض الحج',style: TextStyle(
                 color: Colors.white,
                 fontSize: 16.sp
             ),)),
             TextButton(
                 style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                 Size(300.w,50.h)
                 ),
                 onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSpecialCasesPage()));

                 }, child: Text('حالات خاصة',style: TextStyle(
                 color: Colors.white,
                 fontSize: 16.sp
             ),)),
             TextButton(
                 style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                 Size(300.w,50.h)
                 ),
                 onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideWomenAndHajjPage()));

                 }, child: Text('المرأة والحج',style: TextStyle(
                 color: Colors.white,
                 fontSize: 16.sp
             ),)),
             TextButton(
                 style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                 Size(300.w,50.h)
                 ),
                 onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: (context)=>HealthGuideSwineFluContentPage(selectedID: 0)));

                 }, child: Text('انفلونزا الخنازير',style: TextStyle(
                 color: Colors.white,
                 fontSize: 16.sp
             ),)),

         ],))
       ],),
     ),

   );
  }

}