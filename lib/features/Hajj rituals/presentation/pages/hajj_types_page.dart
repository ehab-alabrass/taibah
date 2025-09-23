import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/pages/hajj_alifrad_page.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/pages/hajj_altamattu_page.dart';
import 'package:taibah/features/Hajj%20rituals/presentation/pages/hajj_quran_page.dart';

import '../../../../core/navigator_utils.dart';
import '../../../../core/utils/constanst/app_colors.dart';

class HajjTypesPage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'مناسك الحج',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          pop(context);
        },icon:Icon(Icons.arrow_back,color: AppColors.primary,) ,),

      ),
      body: Container(

        width: 375.w,
        height: 815.h,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: 370,
              alignment: Alignment.center,
              height: 50.h,
              margin: EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.fourthColor,
              ),
              child: Text(
                'أنواع الحج',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Container(
              width: 370,
              alignment: Alignment.center,
                height: 400.h,
                child:ListView(
              children: [
            buildMenuButton('حج الإفراد', () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HajjAlifradPage()));
            }),
            buildMenuButton('حج القرآن', () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HajjQuranPage()));

            }),
            buildMenuButton('حج التمتع', () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HajjAltamattuPage()));

            }),
              ])),
            // Positioned(
            //   top: .h,
            //   child: Container(
            //     width: 375.h,
            //     height: 50.h,
            //     decoration: const BoxDecoration(
            //       color: Color(0xFF7B6F3F),
            //       borderRadius: BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10))
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  Widget buildMenuButton(String text, VoidCallback onPressed) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.fourthColor,
          padding: EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
  
}