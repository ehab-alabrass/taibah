import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:taibah/features/health/presentaion/pages/befor_hajj/vaccination_content.dart';

class Vaccinations extends StatelessWidget{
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
              child: Text('الدليل الصحي-قبل الحج-التطعيمات',style: TextStyle(fontSize: 20.sp),),
            ),
            Container(
                alignment: Alignment.center,
                height: 300.h,
                child:
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>VaccinationContent(selectedID: 0)));
                        }, child: Text('الحمى الشوكية',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>VaccinationContent(selectedID: 1)));

                        }, child: Text('الانفلونزا',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>VaccinationContent(selectedID: 2)));

                        }, child: Text('الإلتهاب الرئوي',style: TextStyle(
                        color: Colors.white,
                        fontSize: 16.sp
                    ),)),
                    TextButton(
                        style: TextButton.styleFrom(backgroundColor: AppColors.fourthColor,fixedSize:
                        Size(300.w,50.h)
                        ),
                        onPressed: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>VaccinationContent(selectedID: 3)));

                        }, child: Text('الحمى الصفراء',style: TextStyle(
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