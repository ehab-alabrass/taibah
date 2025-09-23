import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taibah/core/utils/constanst/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class FollowUsHomePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
  return Scaffold(
    appBar:  AppBar(
      title: Text('تابعنا',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold,fontSize: 18.sp),),
      centerTitle: true,
    ),
    body: Column(children: [
      Expanded(child: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          Container(
            width: 350.w,
            height: 200.h,
            padding: EdgeInsets.all(10.dm),
            decoration: BoxDecoration(
              color:AppColors.fourthColor.withOpacity(0.7),
              borderRadius: BorderRadius.circular(15)
            ),
            alignment: Alignment.center,
            child: Text(
            textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25.sp
                ),
                'لمعرفة أخر الأخبار والمستجدات الخاصة بنا لا تنسى ان تتابعنا على مواقع التواصل الاجتماعي نتشرف بأن تكون جزء من عائلتنا'),

          ),
          Container(
            width: 350.w,
            height: 300.h,
            padding: EdgeInsets.all(10.dm),
            decoration: BoxDecoration(
                color:AppColors.itemFour,
                borderRadius: BorderRadius.circular(15)
            ),
            alignment: Alignment.center,
            child: ListView(
              children: [
  Container(
    height: 90,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton(onPressed: (){
          launchUrl(Uri.parse('https://www.facebook.com/share/19h25MqmrQ/'));
        }, child: Text('https://www.facebook.com/share/19h25MqmrQ/'
          ,style: TextStyle(
          color: Colors.black,
          decoration: TextDecoration.underline
        ),)),
      ],
    ),
  ),

                Divider(color: Colors.black,thickness: 2.dg,),
                Container(
                  height: 90,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(onPressed: (){
                        launchUrl(Uri.parse('https://wa.me/+963948596608'));
                      }, child: Text('https://wa.me/+963948596608',
                    style: TextStyle(
                    color: Colors.black,
                    decoration: TextDecoration.underline
                ),)),
                    ],
                  ),
                ),

                Divider(color: Colors.black,thickness: 2.dg,),
                Container(
                  height: 90,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(onPressed: (){
                        launchUrl(Uri.parse('https://www.instagram.com/alasalah.haj?igsh=MXFuNGF0YjFmZjBy'));
                      }, child: Text('https://www.instagram.com/alasalah'
                        ,style: TextStyle(
                            color: Colors.black,
                            decoration: TextDecoration.underline
                        ),)),
                    ],
                  ),
                ),


              ],
            ),
          ),
        ],),
      )),
      Container(
        height: 50.h,
        width: 375.w,
        decoration: BoxDecoration(
          color: AppColors.fourthColor,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(15.dm),
            topLeft: Radius.circular(15.dm),
          )
        ),
      ),
    ],),
  );
  }

}